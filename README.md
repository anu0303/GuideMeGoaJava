# GuideMe Goa — Local Tourism Guide App (Android Studio Edition)

Android Studio, Java, MySQL, and OpenStreetMap — a working Android app that
talks to a small REST API (Node/Express), which is the only thing that
touches MySQL. That split is deliberate: an Android app should never hold
your database password directly, so the API sits in between.

```
GuideMeGoa-project/
├── backend/     Node.js + Express REST API, connects to MySQL
└── android/     Android Studio project (Java) — GuideMeGoa
```

---

## 1. Set up MySQL and the backend (run this first)

Using **XAMPP** (MySQL + phpMyAdmin, no separate MySQL install needed):

1. Start **MySQL** from the XAMPP Control Panel.
2. Open **phpMyAdmin** (Admin button next to MySQL, or `localhost/phpmyadmin`).
3. **Import** tab → choose `backend/db/schema.sql` → Go.
4. **Import** tab again → choose `backend/db/seed.sql` → Go.

This creates a `guideme_goa` database with `places`, `categories`,
`guidelines`, `users`, and `favorites` tables, and loads 8 Goa locations
with photos and 6 do's/don'ts each.

Then start the API:

```bash
cd backend
npm install
cp .env.example .env
```

Edit `.env`:
```
PORT=5000
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=guideme_goa
```
(Leave `DB_PASSWORD` blank — XAMPP's MySQL root user has no password by default.)

```bash
npm run dev
```

Confirm it's working in a browser: `localhost:5000/api/places` should show
JSON with 8 places. **Leave this terminal running** the whole time you use
the Android app.

---

## 2. Open the Android project

1. Open **Android Studio** → **Open** → select the `android/` folder
   specifically (not the project root).
2. Let Gradle sync — first time downloads osmdroid, Retrofit, Glide, and
   Material Components, so it can take a few minutes.

No Google Maps API key or billing setup is needed — the map uses
**OpenStreetMap** via the free `osmdroid` library.

## 3. Point the app at your backend

`android/app/src/main/res/values/strings.xml` — the `api_base_url` line:

- **Using the Android emulator**: leave it as `http://10.0.2.2:5000/api/`
  (a special address the emulator uses to reach your PC's `localhost`).
- **Using a real phone** on the same Wi-Fi as your PC: change it to your
  PC's LAN IP instead, e.g. `http://192.168.1.39:5000/api/`. Find your IP
  with `ipconfig` (Windows) or `ifconfig` (Mac/Linux).

If you use a real phone, also add that same IP to
`android/app/src/main/res/xml/network_security_config.xml`, inside the
`<domain-config>` block, e.g.:
```xml
<domain includeSubdomains="false">192.168.1.39</domain>
```
Both files already have a placeholder/example IP in them — **your PC's
Wi-Fi IP can change** any time it reconnects (sleep/wake, router restart).
If the app suddenly can't reach the server, re-run `ipconfig` and check
whether these two files still match.

## 4. Run it

Pick a device (emulator or your phone via USB with USB debugging on) in
Android Studio's device dropdown, then click the green **Run ▶** button.
Allow the location permission if asked (optional — only used for the blue
"you are here" dot on the map).

---

## How the app is structured

- **Explore** (`MainActivity`) — a map that's always visible, with a
  draggable bottom sheet on top. The sheet has two modes:
  - **List mode** (default): search box, category filter chips, and the
    place list.
  - **Detail mode**: tapping a place (from the list or a map marker) swaps
    the sheet's content to show that place's photo, rating, entry fee, best
    time, description, and guidelines — **the map stays visible and zooms
    in on that spot** rather than opening a new screen. "‹ Back to list"
    returns to list mode and zooms the map back out.
- **Do's & Don'ts** (`GuidelinesActivity`) — general Goa-wide etiquette,
  pulled live from the database, split into two cards.
- **Admin** (`AdminActivity`) — add or delete places, demonstrating full
  CRUD against MySQL through the API.

`PlaceDetailActivity` still exists in the project (a full-screen detail
view) but isn't navigated to anymore — it was the original design before
switching to the in-place panel above. Harmless to leave; safe to delete
if you want to tidy up.

## Troubleshooting checklist

If the app shows "Couldn't reach the server":
1. Is the backend terminal still running (`npm run dev`)?
2. Does `api_base_url` in `strings.xml` match your PC's **current** IP
   (`ipconfig`)? It can change between sessions.
3. Does `network_security_config.xml` have that same IP listed?
4. Testing on a real phone: is your phone's Wi-Fi network set to
   **Private** in Windows (Settings → Network & Internet → Wi-Fi → your
   network → Network profile type)? A network marked "Public" blocks
   incoming connections by default, which blocks your phone from reaching
   the backend even on the same Wi-Fi.
5. Test directly from your phone's own browser first:
   `http://<your-PC-IP>:5000/api/places` — if that fails too, it's a
   network/firewall issue, not an app issue.

If a place's photo doesn't load: give it a few seconds (it's fetched live
from `loremflickr.com` by category keyword — beach, church, fort,
waterfall, market, mangrove, cathedral). This needs an internet connection,
separate from your local Wi-Fi connection to the backend.

---

## For your interview/demo

A good order to show it in:

1. **Backend first** — show `localhost:5000/api/places` in a browser, so
   people see the raw JSON coming out of MySQL.
2. **Explore screen** — search, filter by category, tap a place: map stays
   visible and zooms in while the panel below shows its photo and
   guidelines.
3. **Do's & Don'ts** — general etiquette pulled live from the database.
4. **Admin** — add a place on camera, then refresh the list (or check
   phpMyAdmin) to show the row landing in MySQL in real time.
5. If asked "why not connect Android straight to MySQL" — explain the API
   layer: it's the standard pattern (a mobile app should never embed a
   database password), and it's also what would let you swap or scale the
   database later without touching the app.

## Project structure inside `android/`

```
app/src/main/java/com/guidemegoa/app/
├── MainActivity.java          Map + list/detail toggle (home screen)
├── GuidelinesActivity.java    General do's & don'ts
├── AdminActivity.java         Add/delete places (CRUD demo)
├── PlaceDetailActivity.java   Unused full-screen detail view (see above)
├── models/                    Place, Category, Guideline, request/response POJOs
├── network/                   ApiService (Retrofit interface), ApiClient
└── adapters/                  RecyclerView adapters
```

## Tech stack

- **Android:** Java, Android Studio, osmdroid (OpenStreetMap), Retrofit +
  Gson, Glide (image loading), Material Components, RecyclerView, AndroidX
  Splash Screen
- **Backend:** Node.js, Express, `mysql2`
- **Database:** MySQL (`backend/db/schema.sql`, `backend/db/seed.sql`)

## Visual polish

- **Branded splash screen** using your actual logo (background removed,
  transparent PNG) — it scales up and fades in with a slight "pop," the
  tagline fades in just after, then hands off to the main app.
- **Color palette pulled directly from the logo**: deep blue and sky blue
  (the lettering), palm green (the leaves), and pin red (the map marker) —
  the whole app, including the launcher icon, now matches the branding you
  and your partner designed in Canva.
- **Place list rows are elevated cards** with photo thumbnails (rounded
  corners, subtle shadow, ripple on tap) instead of plain rows with a
  colored initial letter.
- Selecting a place highlights its card with a colored border instead of a
  flat background tint.

## Do's & Don'ts is now an interactive checklist

Instead of a flat read-only list, each item has a checkbox. Checked state
is saved on-device (`SharedPreferences`) and survives closing the app — the
same pattern packing-list and trip-prep apps use. A "X of Y checked"
summary sits at the top. Site-specific guidelines in a place's detail panel
are checkable the same way.

## Admin moved out of the main navigation

Adding/deleting places is content-management functionality, not something
a tourist using the app needs — real apps (Google Maps, TripAdvisor, etc.)
never expose that as a primary tab. It's now a small icon in the Explore
screen's toolbar instead of a third bottom-nav tab, so the bottom nav is
just the two things a user actually needs: Explore and Do's & Don'ts.

## Photo loading — a transparent note

Two different generic image services failed to load reliably (loremflickr,
then Picsum's random photos loaded but weren't category-accurate). Current
approach: **every photo is now a real, verified Wikimedia Commons photo of
the actual place** — Baga Beach shows an actual photo of Baga Beach, the
Basilica shows the actual Basilica, etc. These were found via search and
confirmed to exist before being added, using Wikimedia's `Special:FilePath`
mechanism (an extremely reliable, essentially unblockable CDN). Every photo
still has a category-illustration fallback (waves, a building, a leaf, a
moon, a fork & knife) if a specific photo ever fails to load, and Logcat
tagged `ImageLoad` shows the real reason for any failure.

## Explore tab now does something when tapped

Previously tapping "Explore" while already on that screen did nothing —
confusing, since there's only one screen with that bottom nav (Do's &
Don'ts and Admin are separate screens with their own navigation). It now
follows the same pattern as Instagram/Twitter's Home tab: tapping it always
resets to a clean state — closes any open place detail panel, clears the
search box, resets the category filter to "All", and recenters the map.

## Categories now all have at least one place

`Food` previously existed as a category with zero places assigned to it, so
filtering by it showed an empty list. Two Goan restaurants (Martin's Corner,
Fisherman's Wharf) were added, each with full guidelines — the database
needs a re-import (drop + re-import `schema.sql` then `seed.sql`) to pick
this up if you haven't already.

## If you want to extend it further

- Wire up the `users` / `favorites` tables (already in the schema) for
  tourist login + bookmarking places — good "what I'd add next" talking
  point.
- Add pull-to-refresh visual feedback on the place list.
- Cache place photos locally so they don't need to reload every time.
