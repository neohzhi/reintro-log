<div align="center">
  <img src="assets/icons/leaf_rounded_256.png" width="96" height="96" alt="Reintro Log app icon" />
  <h1>Reintro Log</h1>
  <p>An offline-first food reintroduction trial journal built with Flutter. Track food trials, log wellness check-ins, review historical outcomes, and export your records—completely locally with no accounts, analytics, or network access.</p>
  <p>
    <a href="https://github.com/neohzhi/reintro-log/actions/workflows/test.yml"><img src="https://github.com/neohzhi/reintro-log/actions/workflows/test.yml/badge.svg" alt="Tests" /></a>
    <a href="https://github.com/neohzhi/reintro-log/actions/workflows/codeql.yml"><img src="https://github.com/neohzhi/reintro-log/actions/workflows/codeql.yml/badge.svg" alt="CodeQL" /></a>
  </p>
</div>

| Field | Value |
| --- | --- |
| **Package / Application ID** | `reintro_log` / `com.reintrolog.app` |
| **Version** | `1.0.0+1` |
| **Platforms** | Android, iOS `15.0+` |
| **SDK** | Flutter `>=3.50.0` · Dart `>=3.14.0 <4.0.0` |
| **Languages** | English, Bahasa Melayu, தமிழ் (Tamil), 简体中文, 繁體中文 |

---

## Features

- **Food Vault & Categories:** Organize foods by category, track untested vs. completed items, and inspect per-food trial details.
- **Guided Trial Workflow:** Start structured reintroduction trials with a step-by-step flow and optional local reminder notifications (`flutter_local_notifications` + `timezone`).
- **Wellness Check-Ins:** Log symptoms and tolerance notes via a dedicated check-in modal flow.
- **History & Statistics:** Review past trials, outcomes, and summary statistics over time.
- **Guided Onboarding:** Welcome flow with a starter kit and first-trial setup, replayable anytime from Settings.
- **Multilingual Support:** Built-in localization for **English**, **Bahasa Melayu**, **Tamil (தமிழ்)**, **Simplified Chinese (简体中文)**, and **Traditional Chinese (繁體中文)**.
- **Accessibility & Appearance:** Light/dark/system themes, large text toggle, and high-contrast support.
- **CSV Export & Data Control:** Export food and trial records to CSV via the system share sheet, or clear all local data at any time.
- **Strictly Offline & Private:** No network permissions in release builds, no accounts, no ads, and no telemetry—verified by `test/offline_guarantee_test.dart`.

---

## Project Structure

```text
lib/
├── app/                   # Bootstrap, GoRouter config, Material theme, main shell
├── core/                  # animation, constants (legal_copy.dart), l10n, providers, search, services, utils, widgets
├── data/
│   ├── drift/             # Local SQLite database and DAOs
│   └── repositories/      # Concrete food, trial, and settings repository implementations
├── domain/
│   ├── entities/          # Core domain models (foods, trials, app settings)
│   └── repositories/      # Abstract repository contracts
├── features/
│   ├── food_vault/        # Food vault, food detail, and category management
│   ├── history/           # Past reintroduction trial history
│   ├── home/              # Active trial dashboard
│   ├── legal/             # In-app Privacy Policy & Terms of Service viewer
│   ├── onboarding/        # Onboarding flow, starter kit, and tour
│   ├── settings/          # Preferences, notifications, export, and about screen
│   ├── statistics/        # Trial analytics and summaries
│   ├── trial_workflow/    # Trial creation and progression
│   └── wellness_checkin/  # Symptom and wellness check-in sheet
└── l10n/                  # ARB files (en, ms, ta, zh, zh_Hant) and generated AppLocalizations
ios/RunnerTests/           # Native iOS unit tests (1 file)
test/                      # Dart unit & widget tests (30 files, incl. offline_guarantee_test.dart)
assets/
├── icons/                 # App icon assets
├── illustrations/         # Light/dark empty-state SVG illustrations
└── store/                 # App Store & Play Store icon assets
docs/
├── legal/                 # Hosted HTML/Markdown Privacy Policy & Terms of Service
└── STORE_READINESS.md     # Play Store & App Store submission checklist
tool/
└── generate_legal_docs.py # Generates docs/legal/ from lib/core/constants/legal_copy.dart
```

---

## Tech Stack

- **Framework:** Flutter `>=3.50.0` (Dart SDK `>=3.14.0 <4.0.0`)
- **State & Routing:** `flutter_riverpod`, `go_router`
- **Persistence:** `drift` (SQLite), `shared_preferences`, `path_provider`, `path`
- **UI, Assets & Localization:** `material_ui`, `cupertino_ui`, `cupertino_icons`, `flutter_svg`, `flutter_localizations`, `intl`
- **Notifications, Export & Utilities:** `flutter_local_notifications`, `timezone`, `csv`, `share_plus`, `file_picker`, `package_info_plus`, `url_launcher`
- **Codegen & Testing:** `build_runner`, `drift_dev`, `flutter_test`, `flutter_lints`

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `>=3.50.0` (Dart `>=3.14.0 <4.0.0`)
- Xcode (for iOS `15.0+` builds) and/or Android Studio / Android SDK (for Android builds)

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

---

## Privacy & Legal Docs

- Android release builds strip the `INTERNET` permission (`android/app/src/release/AndroidManifest.xml`), and `android:allowBackup="false"` opts out of Android cloud backups (`backup_rules.xml`, `data_extraction_rules.xml`).
- Legal documents: [Privacy Policy](docs/legal/privacy-policy.md) · [Terms of Service](docs/legal/terms-of-service.md) · [Store Readiness](docs/STORE_READINESS.md).
- When `lib/core/constants/legal_copy.dart` is updated, regenerate `docs/legal/` with:

  ```bash
  python3 tool/generate_legal_docs.py
  ```

---

## UI & Motion Guidelines

- Entrance animations belong to **content arriving**, not to UI mode changing.
- If adding mode toggles (such as bulk-edit or drag-to-reorder) to lists, route them through props on the same stable widget rather than a structural branch in `itemBuilder`.

---

## Contributing & Security

See [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), and [SECURITY.md](SECURITY.md).
