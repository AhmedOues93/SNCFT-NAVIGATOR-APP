create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = timezone('utc', now());
  return new;
end;
$$;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  email text not null unique,
  full_name text,
  role text not null default 'admin' check (role in ('admin', 'editor')),
  preferred_locale text not null default 'fr' check (preferred_locale in ('fr', 'ar')),
  is_active boolean not null default true,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.lines (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  line_name text not null,
  color_hex text not null default '#0D2B52',
  valid_from date not null,
  valid_to date not null,
  is_active boolean not null default true,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.stations (
  id uuid primary key default gen_random_uuid(),
  canonical_name_fr text not null unique,
  canonical_name_ar text,
  slug text not null unique,
  lat double precision,
  lng double precision,
  geocode_status text not null default 'missing' check (geocode_status in ('missing', 'ready')),
  is_active boolean not null default true,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create table if not exists public.station_aliases (
  id uuid primary key default gen_random_uuid(),
  station_id uuid not null references public.stations(id) on delete cascade,
  alias_name text not null,
  locale text not null default 'fr' check (locale in ('fr', 'ar')),
  source text not null default 'csv',
  created_at timestamptz not null default timezone('utc', now()),
  unique (station_id, alias_name)
);

create table if not exists public.line_stations (
  id uuid primary key default gen_random_uuid(),
  line_id uuid not null references public.lines(id) on delete cascade,
  station_id uuid not null references public.stations(id) on delete cascade,
  station_order integer not null check (station_order > 0),
  section integer not null default 1 check (section > 0),
  platform_hint text,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now()),
  unique (line_id, station_id),
  unique (line_id, station_order)
);

create table if not exists public.imports (
  id uuid primary key default gen_random_uuid(),
  dataset_type text not null check (dataset_type in ('lines', 'stations', 'schedules', 'fares')),
  source_path text not null,
  source_name text not null,
  line_code text,
  checksum text not null,
  status text not null default 'draft' check (status in ('draft', 'published', 'needs_review', 'failed')),
  row_count integer not null default 0,
  warning_count integer not null default 0,
  notes text,
  metadata jsonb not null default '{}'::jsonb,
  imported_by uuid references auth.users(id) on delete set null,
  imported_at timestamptz not null default timezone('utc', now()),
  published_at timestamptz,
  unique (dataset_type, source_path, checksum)
);

create table if not exists public.schedules (
  id uuid primary key default gen_random_uuid(),
  import_id uuid references public.imports(id) on delete set null,
  line_id uuid not null references public.lines(id) on delete cascade,
  station_id uuid not null references public.stations(id) on delete cascade,
  season text not null,
  direction text not null,
  train_number text not null,
  trip_key text not null,
  stop_sequence integer not null check (stop_sequence > 0),
  scheduled_time time not null,
  valid_from date not null,
  valid_to date not null,
  service_code text not null default 'all',
  service_days text[] not null default array['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'],
  is_published boolean not null default false,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now()),
  unique (line_id, trip_key, station_id, stop_sequence, scheduled_time, valid_from)
);

create table if not exists public.fares (
  id uuid primary key default gen_random_uuid(),
  import_id uuid references public.imports(id) on delete set null,
  line_id uuid not null references public.lines(id) on delete cascade,
  fare_type text not null,
  sections integer not null check (sections > 0),
  price_tnd numeric(10, 3) not null check (price_tnd >= 0),
  pricing_mode text not null check (pricing_mode in ('fixed', 'sectioned')),
  valid_from date not null,
  valid_to date not null,
  is_published boolean not null default false,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now()),
  unique (line_id, fare_type, sections, valid_from, valid_to)
);

create table if not exists public.audit_logs (
  id bigint generated by default as identity primary key,
  actor_user_id uuid references auth.users(id) on delete set null,
  action text not null,
  entity_type text not null,
  entity_id text,
  import_id uuid references public.imports(id) on delete set null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_lines_code on public.lines(code);
create index if not exists idx_stations_slug on public.stations(slug);
create index if not exists idx_line_stations_line_id on public.line_stations(line_id);
create index if not exists idx_line_stations_station_id on public.line_stations(station_id);
create index if not exists idx_imports_dataset_type on public.imports(dataset_type);
create index if not exists idx_imports_line_code on public.imports(line_code);
create index if not exists idx_schedules_line_id on public.schedules(line_id);
create index if not exists idx_schedules_station_id on public.schedules(station_id);
create index if not exists idx_schedules_trip_key on public.schedules(trip_key);
create index if not exists idx_schedules_published on public.schedules(is_published);
create index if not exists idx_fares_line_id on public.fares(line_id);
create index if not exists idx_fares_published on public.fares(is_published);
create index if not exists idx_audit_logs_created_at on public.audit_logs(created_at desc);

drop trigger if exists trg_admin_users_updated_at on public.admin_users;
create trigger trg_admin_users_updated_at
before update on public.admin_users
for each row
execute function public.set_updated_at();

drop trigger if exists trg_lines_updated_at on public.lines;
create trigger trg_lines_updated_at
before update on public.lines
for each row
execute function public.set_updated_at();

drop trigger if exists trg_stations_updated_at on public.stations;
create trigger trg_stations_updated_at
before update on public.stations
for each row
execute function public.set_updated_at();

drop trigger if exists trg_line_stations_updated_at on public.line_stations;
create trigger trg_line_stations_updated_at
before update on public.line_stations
for each row
execute function public.set_updated_at();

drop trigger if exists trg_schedules_updated_at on public.schedules;
create trigger trg_schedules_updated_at
before update on public.schedules
for each row
execute function public.set_updated_at();

drop trigger if exists trg_fares_updated_at on public.fares;
create trigger trg_fares_updated_at
before update on public.fares
for each row
execute function public.set_updated_at();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.admin_users admin_user
    where admin_user.user_id = auth.uid()
      and admin_user.is_active = true
  );
$$;

grant execute on function public.is_admin() to anon, authenticated;

create or replace view public.admin_station_overview as
select
  stations.id,
  stations.canonical_name_fr,
  stations.canonical_name_ar,
  stations.slug,
  stations.lat,
  stations.lng,
  stations.geocode_status,
  coalesce(string_agg(lines.code, ', ' order by lines.code), '') as line_codes
from public.stations
left join public.line_stations on line_stations.station_id = stations.id
left join public.lines on lines.id = line_stations.line_id
group by stations.id;

alter table public.admin_users enable row level security;
alter table public.lines enable row level security;
alter table public.stations enable row level security;
alter table public.station_aliases enable row level security;
alter table public.line_stations enable row level security;
alter table public.imports enable row level security;
alter table public.schedules enable row level security;
alter table public.fares enable row level security;
alter table public.audit_logs enable row level security;

drop policy if exists "admins manage admin users" on public.admin_users;
create policy "admins manage admin users"
on public.admin_users
for all
to authenticated
using (public.is_admin() or auth.uid() = user_id)
with check (public.is_admin());

drop policy if exists "public read active lines" on public.lines;
create policy "public read active lines"
on public.lines
for select
to anon, authenticated
using (is_active = true);

drop policy if exists "admins manage lines" on public.lines;
create policy "admins manage lines"
on public.lines
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "public read active stations" on public.stations;
create policy "public read active stations"
on public.stations
for select
to anon, authenticated
using (is_active = true);

drop policy if exists "admins manage stations" on public.stations;
create policy "admins manage stations"
on public.stations
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "public read station aliases" on public.station_aliases;
create policy "public read station aliases"
on public.station_aliases
for select
to anon, authenticated
using (true);

drop policy if exists "admins manage station aliases" on public.station_aliases;
create policy "admins manage station aliases"
on public.station_aliases
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "public read line stations" on public.line_stations;
create policy "public read line stations"
on public.line_stations
for select
to anon, authenticated
using (true);

drop policy if exists "admins manage line stations" on public.line_stations;
create policy "admins manage line stations"
on public.line_stations
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "admins manage imports" on public.imports;
create policy "admins manage imports"
on public.imports
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "public read published schedules" on public.schedules;
create policy "public read published schedules"
on public.schedules
for select
to anon, authenticated
using (is_published = true);

drop policy if exists "admins manage schedules" on public.schedules;
create policy "admins manage schedules"
on public.schedules
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "public read published fares" on public.fares;
create policy "public read published fares"
on public.fares
for select
to anon, authenticated
using (is_published = true);

drop policy if exists "admins manage fares" on public.fares;
create policy "admins manage fares"
on public.fares
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "admins manage audit logs" on public.audit_logs;
create policy "admins manage audit logs"
on public.audit_logs
for all
to authenticated
using (public.is_admin())
with check (public.is_admin());
