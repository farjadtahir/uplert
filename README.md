# Uplert

Cross-platform uptime monitoring client (iOS & Android) built with Flutter.

The app does **not** run uptime checks on device. It configures monitors, receives push alerts, and visualises historical check data from a Laravel backend.

## Phase 1 status

Scaffold, design tokens / Material 3 theming, navigation shell, domain models, mock repositories, and API contract.

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=USE_MOCK_DATA=true
```

Demo: create a 6-digit passcode on first launch, then use it to unlock.

## Docs

- [API contract](docs/api-contract.md)
- [Assumptions](docs/assumptions.md)

## Structure

Feature-first under `lib/features/<feature>/{data,domain,presentation}` with shared code in `lib/core`.
