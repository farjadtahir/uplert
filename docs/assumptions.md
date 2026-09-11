# Assumptions

Documented decisions for Phase 1 defaults. Update this file when assumptions change.

## Product / hosting

1. **Greenfield Laravel backend** — the mobile app defines the contract first; backend implements it. No existing API was available at scaffold time.
2. **Self-hosted on local device only** — no server URL prompt in the app. API defaults to `http://127.0.0.1:8000/api/v1` via `API_BASE_URL` dart-define.
3. **iOS critical alerts** — supported in the notification design with feature detection and graceful degradation until Apple entitlement is approved. Entitlement request is a store/review consideration (flagged for Phase 5).
4. **Stack is Flutter** — Dart / Riverpod / go_router / drift / fl_chart as specified in the build prompt.

## App behaviour

5. **`USE_MOCK_DATA` controls generated demo monitors only.** It never selected a live API: no API client was ever built, so both settings used the local repositories. With checks now running on device the flag only decides whether the seed ships demo monitors.
6. **Checks run on device** (revised 2026-09-11) — `DeviceCheckEngine` performs real HTTP/TCP/DNS/SSL checks from the phone, and `CheckScheduler` runs them when due while the app is open. This replaces the original assumption that only a backend would run checks. ICMP ping is not possible for an app, so ping monitors use a TCP handshake; heartbeat monitors are inbound and report as unsupported.
7. **Mock seed size defaults to 500 monitors** in Phase 8 for performance validation. Override with `--dart-define=MOCK_MONITOR_COUNT=48` for faster iteration.
8. **Auth is device-local passcode only** — no email/password or server URL. First launch creates a 4-digit passcode stored as PBKDF2 hash in secure storage. Unlocking creates a local session for the mock/live repositories.
9. **Theme preference** is stored in `SharedPreferences` locally in Phase 1. Account-level sync of appearance settings is deferred until settings API is wired.
10. **Snake_case JSON** is the wire format in the API contract; Dart models use camelCase via `json_serializable` field rename (configured when live DTOs land). Phase 1 freezed `toJson` uses Dart field names for local/mock use.

## Platform / store flags

11. **Android notification channels** are immutable for sound/importance — channel IDs will be versioned (`uplert_{priority}_{sound}_vN`). Implementation in Phase 5.
12. **POST_NOTIFICATIONS** (Android 13+), exact alarms, and battery optimisation exemption prompts arrive with notification infrastructure.
13. **Apple Critical Alerts entitlement** and possibly **Time Sensitive** notifications require entitlement / capability setup.
14. **Certificate pinning** is opt-in for self-hosted, off by default, compile flag `ENABLE_CERT_PINNING`.
15. **Sound pack assets** are stubbed (`assets/sounds/.gitkeep`) until Phase 5; real `.caf` / Android `res/raw` files will be added then.

## Out of scope for Phase 1

- Dio client + interceptors for a *backend API* (dio is now used by the check engine)
- Firebase project wiring (removed 2026-09-11: drift, sqlite and Firebase packages
  were unreferenced and were dropped to cut APK size; saved state uses a JSON
  snapshot instead)
- Full charting, forms, security keypad, golden tests
- Paid dependencies (none introduced)

## Phase 2 (dashboard list)

16. **Dashboard list uses server-side query semantics locally** — search, sort, status filter, and pagination are implemented in `MockMonitorRepository.listMonitors` with page size 25.
17. **Swipe actions** on monitor cards call repository methods (`checkNow`, `pauseMonitor`, `muteMonitor`). Mute is stored in-memory only in mock mode.
18. **List density** from settings toggles compact vs comfortable card layout on the dashboard.

## Phase 3 (monitor detail)

19. **Monitor detail shows 24h check history** from mock seed data — response time chart (fl_chart), status timeline, recent checks list, and SSL card when HTTPS monitor has cert data.
20. **Related incidents** on detail are limited to the 5 most recent for that monitor.

## Phase 4 (add/edit monitor)

21. **Multi-step form** — Basics, Schedule, Alerting, Advanced with inline validation and unsaved-changes guard via `PopScope`.
22. **URL normalization** — trims input, prepends `https://` for HTTP/HTTPS/keyword types, lowercases host.
23. **Test check** — edit mode uses `checkNow(id)`; add mode uses `testCheckDraft(Monitor)` which simulates a response in mock mode until the live API supports draft checks.

## Phase 5 (notifications)

24. **Local notifications by default** — `flutter_local_notifications` presents all alerts on-device. FCM is opt-in via `--dart-define=FCM_CONFIGURED=true` when `google-services.json` / `GoogleService-Info.plist` / `firebase_options.dart` are wired. Until then, `LocalPushTransport` simulates inbound payloads.
25. **Push transport abstraction** — `PushTransport` selects `LocalPushTransport` or `FcmPushTransport` via `createPushTransport()`. OS banners always flow through `NotificationCoordinator` → `LocalNotificationService`.
26. **Test notification** — Settings → Notifications → “Send test notification” delivers via the active transport (local sample payload by default).
27. **Android channels** — IDs follow `uplert_{priority}_{soundId}_v1`; custom sound files still stubbed (`assets/sounds/.gitkeep`).
28. **Quiet hours + master mute** — suppress OS banners but alerts are always recorded in the inbox history.
29. **Deep links** — `uplert://monitors/{id}` and `uplert://incidents/{id}` registered on Android/iOS; notification tap and alerts inbox navigate via go_router.

## Phase 6 (security settings)

30. **Security settings screen** — change passcode (4-digit only), biometric toggle, auto-lock timing, privacy toggles (stored locally; platform hardening hooks deferred). Display name defaults to “Administrator” and can be edited from Settings.
31. **Biometric unlock** — `local_auth` on unlock screen when enabled in settings; passcode fallback always available.
32. **Auto-lock** — `AppLifecycleLock` signs out when background duration exceeds `AutoLockTiming`.
33. **Failed attempts** — exponential lockout after 5 failures; optional passcode wipe after 10 when `wipeAfterTenFailedAttempts` is enabled.
34. **Certificate pinning / FLAG_SECURE / app switcher blur** — preference toggles only in Phase 6; native enforcement deferred.

## Phase 7 (analytics, incidents, alerts polish)

35. **Incidents list** — filter chips (all/open/acknowledged/resolved), status and severity pills, pull-to-refresh, inline acknowledge on open incidents.
36. **Incident detail** — timeline (started/acknowledged/resolved), root cause note field, acknowledge and resolve actions, link to monitor detail.
37. **Analytics MVP** — dedicated `AnalyticsRepository` with mock data; 24h/7d/30d range selector; availability donut, uptime bar chart, incident frequency chart, slowest monitors list.
38. **Alerts inbox** — filter chips (all/unread/down/recovered/degraded/SSL), grouped by day (today/yesterday/date), pull-to-refresh, unread badge invalidation on tap.

## Phase 8 (polish, accessibility, golden tests, performance)

39. **500-monitor mock seed** — default via `MOCK_MONITOR_COUNT` dart-define (500). Large seeds use 24 check samples per monitor instead of 96 to keep startup fast.
40. **Dashboard incremental updates** — `watchMonitorStatuses` stream patches visible rows; swipe actions update a single card instead of reloading the full list.
41. **Offline banner** — `connectivity_plus` stream shows cached-data banner on dashboard when offline; no crash on airplane mode.
42. **Accessibility** — chart text summaries via `ChartSemantics`, passcode keypad labels, incident pill semantics, reduce-motion aware nav animations.
43. **Golden tests** — light/dark/AMOLED snapshots for empty state and status pill in `test/golden/`.
44. **Performance tests** — pagination and search benchmarks for 500-monitor seed.

## Phase 9 (release preparation)

45. **App icon & splash** — professional uptime/pulse logo mark in `assets/branding/`; brand green `#0D4A3F`; generated via `flutter_launcher_icons` and `flutter_native_splash`. Reusable `BrandLogo` widget for splash and settings.
46. **Android build flavors** — `dev`, `staging`, `production` product flavors with distinct app names and application ID suffixes. See `docs/release/build-flavors.md`.
47. **iOS flavors** — documented bundle IDs and scheme setup; CLI uses `--dart-define=APP_FLAVOR` until Xcode schemes are duplicated.
48. **Store metadata** — draft App Store and Play Store listings in `docs/store/`.
49. **`AppInfo`** — centralizes version, build number, and flavor-specific display name for settings and `MaterialApp` title.
50. **Delete monitor** — swipe left-to-right Delete on dashboard cards, plus delete in monitor detail; removes related checks/alerts/incidents.
51. **Clear all** — Settings → Clear all resets monitors, alerts, incidents, appearance, and display name to Administrator; passcode is retained.
52. **Add monitor route order** — `/app/monitors/new` is registered before `/app/monitors/:id` so “Add monitor” opens the form instead of treating `new` as a monitor id.
53. **Passcode length** — fixed at 4 digits (`PasscodeService.digits`); no stored length metadata or legacy 6-digit path.
54. **Version display** — Settings reads the installed package version via `package_info_plus`, so it always matches the shipped binary.
55. **Saved state** — monitors, groups, settings, notification profiles, mute
    windows and check history are written to a JSON snapshot in the app's support
    directory after every change, and reloaded before the first frame.
56. **Background checks** — not implemented. Timers stop when the app is
    backgrounded, so checks resume on next launch. True background execution
    needs WorkManager on Android and is heavily limited on iOS.
57. **Screen privacy** — Android maps both privacy toggles onto `FLAG_SECURE`;
    iOS covers the window while inactive. iOS cannot block screenshots.
