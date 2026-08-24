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
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true

# Staging
flutter run --flavor staging --dart-define=APP_FLAVOR=staging

# Production
flutter run --flavor production --dart-define=APP_FLAVOR=production --dart-define=USE_MOCK_DATA=false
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

Android flavors are fully wired in Gradle. For iOS, duplicate the Runner scheme in Xcode for `dev`, `staging`, and `production`, each passing the matching `APP_FLAVOR` via **Build Settings → DART_DEFINES** or `--dart-define` on the Flutter CLI.

Recommended bundle identifiers:

| Flavor | Bundle ID |
|--------|-----------|
| dev | `com.uplert.uplert.dev` |
| staging | `com.uplert.uplert.staging` |
| production | `com.uplert.uplert` |

## Regenerate branding assets

After updating files in `assets/branding/`:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```
