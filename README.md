# Uplert

**Serverless uptime monitoring for iOS and Android.** Uplert runs the probes on
the device itself — no backend to deploy, no account to create, no third party
holding your endpoints.

Built with Flutter. Point it at the services you care about, and it checks them
on a schedule, keeps the history locally, and raises a notification the moment a
monitor changes state.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Platform](https://img.shields.io/badge/platform-iOS%20%7C%20Android-lightgrey)
![Flutter](https://img.shields.io/badge/Flutter-3.44-02569B?logo=flutter)

---

## Why on-device?

Most uptime tools are a hosted service: you hand over your URLs, your auth
headers and your internal hostnames, and you pay per monitor. Uplert inverts
that. The phone is the prober, so:

- **Nothing leaves the device.** Credentials, headers and results stay in the
  app's private storage.
- **It reaches what your phone reaches.** Staging boxes, VPN-only hosts and
  `127.0.0.1` services are all fair game — no allowlisting a vendor's IP range.
- **No running costs.** There is no server, so there is no bill and no tier.

The trade-off is honest and worth stating up front: checks only run while the
app is alive on a device that has network. This is a monitoring companion, not a
replacement for always-on infrastructure alerting.

## Features

**Monitor types** — HTTP/HTTPS status, keyword match (must/must-not contain),
TCP port, DNS resolution, TLS certificate expiry, ping, and inbound heartbeat.

**Per-monitor control** — HTTP method, custom request headers and body, Basic
Auth, expected status codes, timeout, redirect following, TLS verification
toggle, retries before declaring a monitor down, and a degraded-response
threshold.

**Scheduling** — check intervals from 30 seconds to 24 hours, maintenance
windows, pausing, and priority levels (critical → low).

**Alerting** — on-device notifications with per-monitor sounds and vibration
patterns, quiet hours (with per-monitor bypass), repeat-until-acknowledged, and
an alerts inbox with filtering.

**Incidents & analytics** — automatic incident tracking with root-cause notes,
uptime percentages, response-time charts, and slowest-monitor rankings.

**Privacy & lock** — PBKDF2-HMAC-SHA256 passcode (100k iterations, random salt,
constant-time compare) in the platform keystore, biometric unlock, configurable
auto-lock, exponential lockout on failed attempts, and screenshot/app-switcher
blocking.

## Requirements

| | |
|---|---|
| Flutter | 3.44+ (stable) |
| Dart SDK | ^3.12.2 |
| iOS | 13.0+ |
| Android | API 24+ (Android 7.0) |

## Getting started

```bash
flutter pub get
```

```bash
dart run build_runner build --delete-conflicting-outputs
```

```bash
./scripts/run_dev.sh
```

`run_dev.sh` launches the dev flavor with mock data seeded, which is the fastest
way to see a populated app. To run it by hand:

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true
```

On first launch you set a 4-digit passcode; that same passcode unlocks the app
afterwards.

To exercise list performance with a larger seed:

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=MOCK_MONITOR_COUNT=48
```

## Build flavors

Three flavors — `dev`, `staging` and `production` — install side by side with
distinct application IDs and labels. See
[docs/release/build-flavors.md](docs/release/build-flavors.md).

```bash
./scripts/build_android_production.sh
```

> **Before you ship:** `android/app/build.gradle.kts` currently signs release
> builds with the **debug keystore** so that `flutter run --release` works out
> of the box. Generate your own upload keystore, reference it from a
> *gitignored* `android/key.properties`, and point the release `signingConfig`
> at it. Never commit a keystore.

## Testing

```bash
flutter test
```

109 tests cover the check engine, repositories, persistence, serialization,
validators, security services and widget goldens.

Goldens are pixel comparisons and can drift a few pixels across Flutter
versions or host font stacks. If that is the only failure, re-baseline:

```bash
flutter test --update-goldens
```

```bash
flutter analyze
```

## Project structure

Feature-first, with each feature split into its layers:

```
lib/
├── core/            # cross-feature infrastructure
│   ├── checks/        # the probe engine and scheduler
│   ├── security/      # passcode, biometrics, lockout, screen privacy
│   ├── persistence/   # durable JSON snapshot store
│   ├── notifications/ # local notification delivery
│   ├── theme/         # design tokens, light/dark/AMOLED
│   ├── routing/       # go_router configuration
│   └── di/            # Riverpod providers
├── features/        # dashboard, monitors, incidents, alerts,
│                    # analytics, auth, settings, shell
└── l10n/            # localized strings
```

Each feature follows `data/` → `domain/` → `presentation/`.

**Stack:** Riverpod (state), go_router (navigation), Dio (HTTP), Freezed +
json_serializable (models), fl_chart (charts), flutter_secure_storage
(credentials), flutter_local_notifications (alerts).

## Security notes

Worth understanding before you trust it with production endpoints:

- **Monitor configuration is stored unencrypted.** State lives in a JSON file in
  the app's private support directory. On iOS and Android that directory is
  sandboxed from other apps, but it is *not* encrypted at rest beyond the OS
  disk encryption — so a rooted or jailbroken device can read any Basic Auth
  credentials or `Authorization` headers you configured. Only the passcode hash
  goes to the Keychain / Android Keystore. Android backups are disabled
  (`allowBackup="false"`) so this file is not copied off the device.
- **TLS verification is on by default** and can only be disabled per monitor,
  deliberately, via *Verify SSL*. Turning it off means that monitor's check
  accepts any certificate — use it only for hosts with known-bad certs.
- **iOS sets `NSAllowsArbitraryLoads`.** Probing plain `http://` endpoints
  requires relaxing App Transport Security. If you only ever monitor HTTPS,
  remove that key from `ios/Runner/Info.plist`. Note that Android does *not*
  permit cleartext, so `http://` monitors need a network security config there.
- **The passcode is 4 digits**, a 10,000-value space. Exponential lockout after
  failed attempts is the mitigation; the passcode gates the UI, not the data.

Found something? Please open an issue rather than a public PR with the details.

## Documentation

- [API contract](docs/api-contract.md) — the server shape the app was designed
  against, for anyone adding an optional sync backend
- [Assumptions](docs/assumptions.md) — product and technical decisions
- [Build flavors](docs/release/build-flavors.md)
- [App Store listing draft](docs/store/app_store_listing.md)
- [Play Store listing draft](docs/store/play_store_listing.md)

## Contributing

Issues and pull requests are welcome. Please run `flutter analyze` and
`flutter test` before opening a PR, and keep new code inside the existing
feature-first layering.

## License

[MIT](LICENSE) © Farjad Tahir
