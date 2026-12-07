<div align="center">
  <img src="assets/icons/leaf_rounded_1024.png" width="96" height="96" alt="Reintro Log app icon" />
  <h1>Reintro Log</h1>
  <p>An offline-first food reintroduction trial journal built with Flutter. Track food trials, log wellness check-ins, review historical outcomes, and export your records—completely locally with no accounts, analytics, or network access.</p>
</div>

- **Package Name:** `reintro_log`
- **Platforms:** Android, iOS, Web
- **Dart SDK:** `>=3.14.0 <4.0.0`

---

## Features

- **Food Vault & Categories:** Organize foods by category, track untested vs. completed items, and inspect per-food trial details.
- **Guided Trial Workflow:** Start structured reintroduction trials with a step-by-step flow and optional local reminder notifications.
- **Wellness Check-Ins:** Log symptoms and tolerance notes via a dedicated check-in modal flow.
- **History & Statistics:** Review past trials, outcomes, and summary statistics over time.
- **Guided Onboarding:** Welcome flow with a starter kit and first-trial setup, replayable anytime from Settings.
- **Accessibility & Appearance:** Light/dark/system themes, large text toggle, and high-contrast support.
- **CSV Export & Data Control:** Export food and trial records to CSV via the system share sheet, or clear all local data at any time.
- **Strictly Offline & Private:** No network permissions, no accounts, no ads, and no telemetry—verified by `test/offline_guarantee_test.dart`.

---

## Project Structure

```text
lib/
├── app/                   # Bootstrap, GoRouter config, Material theme, main shell
├── core/                  # Motion constants, providers, search, export/notification/storage services
├── data/
│   ├── drift/             # Local SQLite database and DAOs
│   └── repositories/      # Concrete food, trial, and settings repository implementations
├── domain/
│   ├── entities/          # Core domain models (foods, trials, app settings)
│   └── repositories/      # Abstract repository contracts
└── features/
    ├── food_vault/        # Food vault, food detail, and category management
    ├── history/           # Past reintroduction trial history
    ├── home/              # Active trial dashboard
    ├── legal/             # In-app Privacy Policy & Terms of Service viewer
    ├── onboarding/        # Onboarding flow, starter kit, and tour
    ├── settings/          # Preferences, notifications, export, and about screen
    ├── statistics/        # Trial analytics and summaries
    ├── trial_workflow/    # Trial creation and progression
    └── wellness_checkin/  # Symptom and wellness check-in sheet
assets/
├── icons/                 # App icon assets
└── illustrations/         # Light/dark empty-state SVG illustrations
docs/
├── legal/                 # Hosted HTML/Markdown Privacy Policy & Terms of Service
├── STORE_READINESS.md     # Play Store & App Store submission checklist
└── IOS_BACKUP_OPTIONAL.md # iOS iCloud backup configuration notes
tool/
└── export_legal_docs.py   # Generates docs/legal/ from Dart legal copy
```

---

## Tech Stack

- **Framework:** Flutter (Dart SDK `>=3.14.0 <4.0.0`)
- **State & Routing:** `flutter_riverpod`, `go_router`
- **Persistence:** `drift` (SQLite), `path_provider`, `path`
- **UI & Assets:** `material_ui`, `cupertino_ui`, `flutter_svg`
- **Notifications & Export:** `flutter_local_notifications`, `timezone`, `csv`, `share_plus`, `file_picker`
- **Codegen & Testing:** `build_runner`, `drift_dev`, `flutter_test`

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (compatible with Dart `>=3.14.0 <4.0.0`)
- Xcode (for iOS builds) and/or Android Studio / Android SDK (for Android builds)

### Setup & Run

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Drift database code (if schema/DAOs changed)
dart run build_runner build --delete-conflicting-outputs

# 3. Run static analysis and tests
flutter analyze
flutter test

# 4. Run the app
flutter run
```

### Regenerating Legal Docs

When `legal_copy.dart` is updated, regenerate the static HTML/Markdown files in `docs/legal/`:

```bash
python3 tool/export_legal_docs.py
```

---

## UI & Motion Guidelines

- Entrance animations belong to **content arriving**, not to UI mode changing.
- If adding mode toggles (such as bulk-edit or drag-to-reorder) to lists, route them through props on the same stable widget rather than a structural branch in `itemBuilder`.
