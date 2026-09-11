# Uplert

Cross-platform uptime monitoring client (iOS & Android) built with Flutter.

The app runs uptime checks **on device**: it performs the HTTP, TCP, DNS and TLS probes itself, stores the results locally, and raises a local notification when a monitor changes state. No server is required.

## Run (development)

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
./scripts/run_dev.sh
```

Or manually:

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true
```

Demo: create a 4-digit passcode on first launch, then use it to unlock.

### Faster iteration (48 monitors)

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=MOCK_MONITOR_COUNT=48
```

## Release builds

See [Build flavors](docs/release/build-flavors.md).

```bash
./scripts/build_android_production.sh
```

## Branding

Regenerate launcher icons and native splash after changing `assets/branding/`:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## Docs

- [API contract](docs/api-contract.md)
- [Assumptions](docs/assumptions.md)
- [Build flavors](docs/release/build-flavors.md)
- [App Store listing draft](docs/store/app_store_listing.md)
- [Play Store listing draft](docs/store/play_store_listing.md)

## Structure

Feature-first under `lib/features/<feature>/{data,domain,presentation}` with shared code in `lib/core`.
