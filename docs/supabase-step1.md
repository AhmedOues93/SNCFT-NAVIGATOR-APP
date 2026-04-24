# Supabase Step 1

Ce dépôt prépare l’étape 1 du backend SNCFT avec :

- migrations SQL dans `supabase/migrations`
- auth SSR Supabase pour le dashboard admin Next.js
- routes admin protégées
- scripts de création de compte admin
- scripts d’import CSV depuis `data/`

## Variables d’environnement

Créez `apps/admin-dashboard/.env.local` à partir de `apps/admin-dashboard/.env.example`.

Variables utilisées :

- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` : optionnel, seulement si vous utilisez encore la clé legacy
- `SUPABASE_SERVICE_ROLE_KEY`
- `SUPABASE_DB_URL` : optionnel, utile pour `supabase db push`

## Migrations

Depuis `apps/admin-dashboard` :

```bash
npm run db:push -- --db-url "$SUPABASE_DB_URL"
```

Alternative sans variable shell :

```bash
npx supabase db push --db-url "postgresql://postgres:[PASSWORD]@db.<project-ref>.supabase.co:5432/postgres"
```

## Création du premier admin

Depuis `apps/admin-dashboard` :

```bash
npm run admin:create -- --email admin@sncft.tn --password "MotDePasseSolide123!" --name "Admin SNCFT"
```

Le script :

- crée l’utilisateur Auth avec confirmation e-mail activée
- insère la ligne correspondante dans `public.admin_users`

## Import CSV

Depuis `apps/admin-dashboard` :

```bash
npm run db:import
```

Le script lit les CSV du dossier `data/` comme source de vérité et synchronise :

- `lines`
- `stations`
- `station_aliases`
- `line_stations`
- `imports`
- `schedules`
- `fares`
- `audit_logs`

Notes métier actuelles :

- les horaires de la ligne A restent en `needs_review`
- les tarifs de la ligne A restent non publiés
- les lignes D et E sont publiées
