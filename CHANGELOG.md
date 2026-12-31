# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [PackSmart v1.0.0] - 2026-12-31 IST

- **Status**: All PackSmart offline features implemented and verified.
- **Verification**:
  - `flutter pub get`: Passed
  - `flutter analyze`: **No issues found!**
  - `flutter test`: **32/32 tests passed!**

### Progression Summary
- Configured `Source-Code/` in-place as **PackSmart** (`com.example.packsmart`) with Material 3 light/dark travel-inspired theme.
- Implemented validated, JSON-serializable models: `Trip`, `PackingItem`, `ForgottenItem`, and `PackingTemplate`.
- Built `SplashScreen`, `DashboardScreen`, `TripFormScreen` (preset/custom trip types, rich weather options, live duration & date validation), `TripChecklistScreen` (7 categories, item CRUD, inline quantities, search, category/status filters, Undo delete, confirmation-guarded reset), `ForgottenItemsScreen`, `TravelOverviewScreen`, and `SettingsScreen`.
- Added offline `PackingGenerator` (duration scaling, one-time essentials kept at qty 1, duplicate merging), `DefaultTemplates`, `LocalStorageService`, `PackSmartController`, `ForgottenRecommender`, and privacy-safe `PackingShareService`.
- Added automated test suites covering models, validation, all 16 trip-type × weather combinations, duplicate merging, recommender dismissal, offline restart persistence, sharing privacy, and checklist UI filters/reset.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
