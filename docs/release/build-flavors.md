# Build flavors

Uplert ships three environments aligned with `--dart-define=APP_FLAVOR` and Android product flavors.

| Environment | Android flavor | `APP_FLAVOR` | Application ID suffix | Display name |
|-------------|----------------|--------------|----------------------|--------------|
| Development | `dev` | `dev` | `.dev` | Uplert Dev |
| Staging | `staging` | `staging` | `.staging` | Uplert Staging |
| Production | `production` | `production` | _(none)_ | Uplert |

## Run locally

```bash
# Development (default for local work)
./scripts/run_dev.sh

# Or manually — Android requires --flavor; iOS uses dart-define only
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true   # Android
flutter run --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true              # iOS
```

Use a smaller mock seed during development:

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=MOCK_MONITOR_COUNT=48
```

## Release builds

```bash
# Android App Bundle
flutter build appbundle --flavor production --dart-define=APP_FLAVOR=production --dart-define=USE_MOCK_DATA=false

# Android APK (staging QA)
flutter build apk --flavor staging --dart-define=APP_FLAVOR=staging

# iOS (requires matching Xcode scheme — see below)
flutter build ios --dart-define=APP_FLAVOR=production --dart-define=USE_MOCK_DATA=false
```

## iOS schemes

Android flavors are fully wired in Gradle. On iOS, **`--flavor` is not used** — pass `APP_FLAVOR` via `--dart-define` instead (the run scripts detect the target platform automatically).

Optional: duplicate the Runner scheme in Xcode for `dev`, `staging`, and `production` with matching `Debug-{flavor}` build configurations if you need distinct bundle IDs on iOS.

## Notifications

Local notifications are used by default. To enable FCM after adding Firebase config files:

```bash
flutter run --dart-define=FCM_CONFIGURED=true ...
```

## Regenerate branding assets

After updating files in `assets/branding/`:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```
