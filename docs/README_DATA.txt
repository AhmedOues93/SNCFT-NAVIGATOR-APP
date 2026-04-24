SNCFT Journey Planner Data Pack

Final line mapping:
- A = Banlieue Sud / Tunis <-> Erriadh
- D = Tunis <-> Goubaa
- E = Tunis <-> Bougatfa

Data source rule for Codex:
- CSV files in /data are the source of truth for app logic.
- Images in /images are for design inspiration and manual verification only.

Important validation note:
- schedules_line_D_goubaa.csv and schedules_line_E_bougatfa.csv are populated.
- schedules_line_A_banlieue_sud_candidate_needs_validation.csv is a candidate starter from the available image and MUST be validated/completed in the admin dashboard before production use.


Build a production-grade SNCFT journey planner MVP inspired by DB Navigator.

IMPORTANT:
This app must work even if some schedule CSV files are incomplete.
Line A schedules are currently placeholder/template data.
The system must allow replacing schedules later through the admin dashboard by uploading new CSV files.
Do not hardcode train times in the app.

PROJECT GOAL:
Create a professional train journey planner for SNCFT-like suburban lines.
No realtime train GPS tracking.
Static schedules only, managed by CSV/admin dashboard.

TECH STACK:
- Flutter for Android + Web user app
- Next.js + React for admin dashboard
- Supabase PostgreSQL + Supabase Auth
- OpenStreetMap / Nominatim for maps and geocoding
- Architecture must allow switching later to Google Maps or Mapbox

LINE MAPPING:
- Line A = Banlieue Sud / Tunis ↔ Erriadh
- Line D = Tunis ↔ Goubaa
- Line E = Tunis ↔ Bougatfa

DATA:
Use CSV files in /data as initial seed data:
- fares_all_lines.csv
- schedules_line_D.csv
- schedules_line_E.csv
- schedules_line_A_template.csv

CSV data is the source of truth.
Images are only for UI/design inspiration, not for timetable extraction.

USER APP REQUIREMENTS:
The user app must behave like a simplified DB Navigator:

1. Home screen:
- From field:
  - current GPS location
  - manual address
  - station selection
- To field:
  - address
  - station
- Leave now
- Depart at
- Search button

2. Journey planning:
- Detect nearest station from GPS/location
- Estimate walking time using 5 km/h
- Find next train from static schedule CSV
- Calculate:
  - leave home time
  - walking time to station
  - waiting time
  - train departure time
  - train arrival time
  - total duration
  - fare
- Show alternative next trains

3. Results screen:
Display journey cards like:
- Leave at 07:42
- Walk 10 min to station
- Wait 3 min
- Train 07:55 → 08:25
- Arrive 08:30
- Total 48 min
- Fare

4. Trip detail screen:
Use vertical timeline:
- Walk
- Wait
- Train
- Arrival

5. If schedule data is missing:
- Show clear message:
  "Horaires non disponibles pour cette ligne actuellement"
- Do not crash.

DESIGN REQUIREMENTS:
Make the app modern, clean, and professional.
Inspired by DB Navigator principles, but with SNCFT visual identity.

Use:
- white background
- dark blue
- turquoise accents
- rounded cards
- clean typography
- big hero train/station image
- smooth transitions
- professional public transport look

Use the images in /assets/images creatively:
- hero section
- cards
- onboarding/splash
Do not use them as ugly background everywhere.
Crop/overlay/gradient them professionally.

ADMIN DASHBOARD REQUIREMENTS:
Build a complete web admin dashboard ready for deployment on Netlify.

Must include:
- Login page with Supabase Auth
- Protected routes
- Sidebar dashboard
- Manage stations
- Manage lines
- Manage schedules
- Manage fares
- Upload CSV schedules
- Upload CSV fares
- Preview CSV before publishing
- Validate CSV structure
- Publish changes
- Rollback last import
- Audit log showing who changed what and when

Admin must be able to replace incomplete schedules later without code changes.

DATABASE TABLES:
Create Supabase SQL schema for:
- stations
- lines
- schedules
- fares
- imports
- audit_logs
- admin_users if needed

SCHEDULE FORMAT:
Normalized schedule rows should support:
- line
- direction
- train_number
- station
- station_order
- departure_time
- valid_from
- valid_to
- service_days

FARE LOGIC:
- Line A: Banlieue Sud / Erriadh
- Line D: Goubaa
- Line E: Bougatfa
- Support fixed fares and section-based fares.
- Fare calculation must be modular and editable from admin.

MAP / LOCATION:
Use OpenStreetMap/Nominatim now.
Create provider abstraction:
- OSMProvider now
- GoogleMapsProvider later
So the map/geocoding service can be replaced without rewriting the app.

ARCHITECTURE:
Use clean architecture.
Separate:
- UI
- data models
- repositories
- routing engine
- fare engine
- CSV import logic
- map/geocoding provider

QUALITY:
- Type-safe models
- Good error handling
- Loading states
- Empty states
- Mobile-first responsive design
- Clean README
- Setup instructions
- APK build instructions
- Web deploy instructions
- Supabase setup instructions

DELIVERABLES:
Generate:
1. Full monorepo folder structure
2. Flutter app
3. Next.js admin dashboard
4. Supabase SQL schema
5. CSV seed/import scripts
6. README with exact commands
7. Netlify deployment instructions
8. Android APK build instructions

IMPORTANT WORKFLOW:
First, do not code immediately.
Start by showing:
1. Proposed architecture
2. Folder structure
3. Database schema
4. CSV formats
5. UI screens
6. Routing algorithm

After I approve, start coding.