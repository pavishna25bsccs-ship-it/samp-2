# PackSmart — Implementation Plan (25 Development Stages)

> **App Name:** PackSmart  
> **Platform:** Android & Web (Flutter, offline-first)  
> **Working Folder:** `Source-Code/`  
> **Status:** Planning (awaiting approval before modifying app code)

---

## 1. Goal & Scope

- **Statement:** PackSmart is an offline-first travel packing checklist app for travelers who want to organize trips, generate smart category-based packing lists, track packing progress, and reuse templates without needing an account or internet connection.
- **Outcome:** Opening PackSmart shows a clean Material 3 dashboard with active trips, packing progress, quick trip creation, categorized checklists, reusable templates, search/filter, and persistent local storage across app restarts—all working 100% offline.

## 2. Preserved Project Files

The following repository files and folders are preserved untouched:
- `.agents/` (commit-progression-changelog-builder skill)
- `setup/` (`AGENTS.md`, `COMMIT_COMMAND.md`, `README.md`, `setup.ps1`, `setup.sh`, `keylogger/`)
- `apk/README.md`
- `assets/README.md` and `assets/screenshots/`
- `opencode.json`, `CHANGELOG.md`, `PROMPT.md`, `README.md`

> **Note on `Source-Code/`:** Currently contains the `rainwater_calculator` placeholder shell. Upon approval, `Source-Code/` will be refactored in-place into `packsmart` (package name, app title, theme, models, services, screens, and tests).

---

## 3. Navigation & Screens

Bottom `NavigationBar` (4 destinations, `IndexedStack`):
1. **Home (`DashboardScreen`)** — Active trip overview, overall packing progress, quick actions, and recent trips.
2. **Trips (`TripsScreen`)** — Full trip list with search, status filter (Upcoming / Completed / Archived), and create/edit/delete trip flows.
3. **Templates (`TemplatesScreen`)** — Built-in and custom reusable packing templates (Beach, Business, Weekend, Trekking, International) with one-tap apply to a trip.
4. **Settings (`SettingsScreen`)** — Theme mode (System / Light / Dark), default checklist preferences, local backup/export info, and reset/clear options.

Secondary pushed screens:
- **Trip Detail / Checklist (`TripChecklistScreen`)** — Categorized packing items, check/uncheck toggles, quantities, priority tags, notes, add/edit/delete items, search/filter (All / Unpacked / Packed), and progress summary.
- **Create / Edit Trip (`TripFormScreen`)** — Destination, start/end dates, trip type, traveler count, and optional starter template selection.
- **Template Detail (`TemplateDetailScreen`)** — View/edit items inside a reusable template.

---

## 4. Data Model & Offline Persistence

All data is stored locally on-device using `shared_preferences` (JSON serialization) — zero network calls, zero login required.

- **`Trip`**: `id`, `name`, `destination`, `startDate`, `endDate`, `tripType`, `travelers`, `notes`, `isArchived`, `items: List<PackingItem>`, `createdAt`, `updatedAt`.
- **`PackingItem`**: `id`, `name`, `category` (Clothing, Toiletries, Electronics, Documents, Health, Misc), `quantity`, `isPacked`, `isEssential`, `notes`.
- **`PackingTemplate`**: `id`, `name`, `tripType`, `isBuiltIn`, `items: List<PackingItem>`.
- **`AppSettings`**: `themeMode`, `showPackedItems`, `confirmDelete`.

---

## 5. Architecture & Theme (`Source-Code/lib/`)

Material 3 light & dark themes (`ColorScheme.fromSeed`, teal/ocean seed `#0E7490` with high-contrast surfaces and rounded cards).

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── core/
│   └── constants.dart
├── models/
│   ├── packing_item.dart
│   ├── packing_template.dart
│   ├── trip.dart
│   └── app_settings.dart
├── providers/
│   └── packsmart_controller.dart   # ChangeNotifier state management
├── routes/
│   └── app_routes.dart
├── services/
│   └── local_storage_service.dart  # SharedPreferences JSON persistence
├── theme/
│   └── app_theme.dart              # Material 3 light/dark theme
├── utils/
│   ├── date_utils.dart
│   └── default_templates.dart
├── widgets/
│   ├── progress_ring.dart
│   ├── trip_card.dart
│   ├── packing_item_tile.dart
│   └── empty_state.dart
└── screens/
    ├── dashboard_screen.dart
    ├── trips_screen.dart
    ├── trip_form_screen.dart
    ├── trip_checklist_screen.dart
    ├── templates_screen.dart
    ├── template_detail_screen.dart
    └── settings_screen.dart
```

---

## 6. All 25 Development Stages

| Stage | Milestone | Deliverable | Verification / Artifact |
| :--- | :--- | :--- | :--- |
| 1 | Audit & Baseline | Audit repo structure, toolchain, Git status, and agent wiring | Audit report |
| 2 | Implementation Plan | Create `IMPLEMENTATION_PLAN.md` and confirm scope | Plan approval |
| 3 | App Identity & Config | Rename package/title to PackSmart, update `pubspec.yaml`, Android `applicationId` | `flutter pub get` |
| 4 | Theme System | Implement Material 3 light/dark themes and typography in `app_theme.dart` | `flutter analyze` |
| 5 | Core Constants & Utils | Add categories, date helpers, and ID generator | Unit tests |
| 6 | Data Models | Implement `Trip`, `PackingItem`, `PackingTemplate`, `AppSettings` with JSON serialization | Unit tests |
| 7 | Default Templates Data | Seed built-in offline templates (Weekend, Beach, Business, Trekking, International) | Unit tests |
| 8 | Local Storage Service | Implement `LocalStorageService` with `shared_preferences` and safe fallback | Unit tests |
| 9 | State Controller | Build `PackSmartController` (`ChangeNotifier`) for CRUD, search, filter, and persistence | Unit tests |
| 10 | App Shell & Navigation | Wire 4-tab `NavigationBar` (`Home`, `Trips`, `Templates`, `Settings`) with `IndexedStack` | Screenshot `02-app-shell.png` |
| 11 | Reusable UI Widgets | Build `TripCard`, `ProgressRing`, `PackingItemTile`, and `EmptyState` | Widget tests |
| 12 | Dashboard Screen | Show active trip hero card, overall progress, quick-add CTA, and recent trips | Screenshot `03-dashboard.png` |
| 13 | Trips List Screen | List all trips with search bar and status filter chips | Widget tests |
| 14 | Create / Edit Trip Form | Build `TripFormScreen` with validation, date pickers, trip type, and starter template | Widget tests |
| 15 | Trip Checklist Screen | Categorized checklist with check/uncheck toggles, progress bar, and bulk actions | Screenshot `04-checklist.png` |
| 16 | Item CRUD & Details | Add, edit, delete packing items with quantity, essential flag, and notes | Widget tests |
| 17 | Checklist Filter & Search | Filter by All / Unpacked / Packed / Essentials and live search | Widget tests |
| 18 | Templates Library Screen | Browse built-in and custom templates and apply one-tap to any trip | Screenshot `05-templates.png` |
| 19 | Custom Template Editor | Create, rename, edit items, and delete custom templates | Widget tests |
| 20 | Settings Screen | Theme switcher (System / Light / Dark), display preferences, and clear-data confirmation | Screenshot `06-settings.png` |
| 21 | Duplicate & Archive Trip | Support duplicating existing trips and archiving/unarchiving completed trips | Widget tests |
| 22 | Offline Persistence QA | Verify full state restore across restarts and handle corrupted/empty storage safely | Integration/unit tests |
| 23 | Accessibility & Polish | Add semantic labels, empty states, snackbars with undo, and responsive layout checks | `flutter analyze` |
| 24 | Automated Testing | Complete unit & widget test suite covering core flows and edge cases | `flutter test` |
| 25 | Release Build & Final Report | Build release APK/AAB into `apk/`, update `README.md`, keylogger check, final commit | Final report + APK/AAB sizes |

---

## 7. Risks & Open Questions

- **Flutter/Dart CLI in sandbox:** `flutter --version` and `dart --version` timed out inside the sandbox earlier; builds/tests may need to be run outside the sandbox or directly in your terminal.
- **App Icon:** `assets/icon.png` is currently missing; default Flutter icon will remain until an icon image is added.
- **Android Release Signing:** Uses debug signing config until a production keystore is configured.
