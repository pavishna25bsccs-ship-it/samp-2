# PackSmart

> **Platform:** Android & Web (Flutter, 100% Offline-First)  
> **Package ID:** `com.example.packsmart`  
> **Latest Version:** `v1.0.0`  
> **Status:** Complete & Verified (0 analysis issues, 32/32 tests passing)

---

## Description

**PackSmart** is a modern, offline-first travel packing checklist application built with Flutter and Material 3. It helps travelers organize trips, automatically generate personalized packing lists based on trip type, duration, and weather, track packing progress in real time, reuse packing templates, and learn from past trips by logging and recommending forgotten items — all stored locally on-device with no account, no internet connection, and no unnecessary permissions.

---

## Key Features

- **Splash Screen & Home Dashboard:** Branded launch screen and overview displaying overall packing progress, saved trips, packed vs. pending counts, and quick shortcuts (`Create trip`, `Saved lists`, `Forgotten`).
- **Create & Edit Trips:** Input trip name, destination, travel dates with live duration calculation and date validation, traveler count, notes, preset/custom trip types (`Weekend`, `Trekking`, `Business`, `Custom`), and rich weather options (`Hot`, `Cold`, `Rainy`, `Mild`).
- **Offline Rule-Based Packing Generator:** Automatically builds deduplicated packing lists scaled by trip duration while keeping one-time essentials (chargers, first aid kit, ID) at quantity `1` and merging duplicates case-insensitively.
- **Categorized Checklists:** Organizes items across 7 categories (`Clothing`, `Toiletries`, `Documents`, `Electronics`, `Medicines`, `First Aid`, `Travel Essentials`) with checkboxes, inline positive-only quantity controls (`>= 1`), add/edit/rename/delete (with Undo), live search, category/status filters, remaining counts, and confirmation-guarded checklist reset.
- **Editable Packing Templates:** Built-in `Weekend Getaway`, `Trekking Adventure`, and `Business Trip` templates stored locally via `shared_preferences` and extensible with custom templates.
- **Manual Forgotten Items & Smart Recommendations:** Manually log forgotten items after trips (never assuming unchecked items were forgotten). When creating similar trips, PackSmart suggests them with a **"Forgot last time"** label and **Include** / **Dismiss** options while preventing duplicates.
- **Travel Overview & Privacy-Safe Sharing:** Displays trip details and packing progress with a formatted share summary that excludes private trip/item notes by default.
- **Settings & On-Device Privacy:** App information, clear privacy guarantees (no accounts, no internet, no extra permissions), and confirmation-guarded local data deletion.

---

## Sequence of Coding

1. **Audit & Planning:** Repository inspection, conflict resolution, `.gitignore` cleanup, and 25-stage `IMPLEMENTATION_PLAN.md`.
2. **Project Configuration & Theme:** Configured `Source-Code/` in-place as `packsmart` with Material 3 light/dark travel-inspired theme (`oceanTeal`, `sunsetAmber`, `coastalSage`).
3. **Data Models & Validation:** Built `Trip`, `PackingItem`, `ForgottenItem`, and `PackingTemplate` with unique IDs, validation, timestamps, and JSON serialization.
4. **Offline Persistence & Templates:** Implemented `LocalStorageService`, `DefaultTemplates`, and auto-saving `PackSmartController`.
5. **Core Screens & Generators:** Built `SplashScreen`, `DashboardScreen`, `TripFormScreen`, `PackingGenerator`, `TripChecklistScreen`, `ForgottenItemsScreen`, `ForgottenRecommender`, `TravelOverviewScreen`, `PackingShareService`, and `SettingsScreen`.
6. **Automated Testing & Verification:** Verified all 16 trip-type × weather combinations, duplicate merging, offline CRUD persistence across restarts, search/filter/reset UI, privacy-safe sharing, and validation rules.

---

## Technical Aspects

| Category | Technology / Choice |
| :--- | :--- |
| **Framework & Language** | Flutter `3.50.4` (stable), Dart `3.14.4` |
| **UI & Design** | Material 3 (`ColorScheme.fromSeed`, light & dark themes, responsive cards, 48px accessible targets) |
| **State Management** | `ChangeNotifier` (`PackSmartController`) |
| **Local Storage** | `shared_preferences` (`^2.5.3`) with JSON serialization |
| **Sharing & Privacy** | `PackingShareService` (clipboard formatted summary, private notes off by default) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` (`flutter_lints ^6.0.0`) |
| **Version Control** | Git (`main` branch, commit-progression workflow) |

---

## Outcomes

- **Fully Functional Offline App:** Works end-to-end without accounts, backend servers, or internet access.
- **Verified Quality:** `flutter analyze` reports **0 issues**, and `flutter test` passes **32/32 automated unit and widget tests**.
- **Clean Architecture:** Organized into `core/`, `models/`, `providers/`, `screens/`, `services/`, `theme/`, `utils/`, and `widgets/` inside `Source-Code/lib/`.

---

## Workflow

1. **Create Trip** → Choose destination, dates (auto-duration), trip type (`Weekend` / `Trekking` / `Business` / `Custom`), and weather (`Hot` / `Cold` / `Rainy` / `Mild`).
2. **Generate Packing List** → Review personalized, deduplicated checklist grouped into 7 categories.
3. **Pack & Track** → Toggle checkboxes, adjust quantities, search/filter items, and monitor real-time completion progress.
4. **Log Forgotten Items** → Manually record anything missed after a trip to receive **"Forgot last time"** recommendations on future similar trips.
5. **Share & Manage** → Copy/share a privacy-safe summary or manage/reset local data in **Settings & privacy**.

---

## Setup & Installation

### Prerequisites
- Flutter SDK (`3.50.4` stable or compatible) & Dart (`>=3.14.3`)
- Android SDK & JDK 17 (for Android builds)
- Git

### Run Locally
```bash
git clone https://github.com/pavishna25bsccs-ship-it/samp-2.git
cd samp-2/Source-Code
flutter pub get
flutter run
```

### Verify Quality
```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```

---

## Future Enhancements

- Native OS share sheet integration (`share_plus`) alongside clipboard copy.
- Export/import encrypted local backup files (JSON).
- Custom app icon (`assets/icon.png` + `flutter_launcher_icons`).
- Local departure reminder notifications (optional, opt-in).
- Multi-currency / luggage weight estimator.

---

## Changelog

Full change history and test verification results are documented in [CHANGELOG.md](CHANGELOG.md).
