# Assumptions

Documented decisions for Phase 1 defaults. Update this file when assumptions change.

## Product / hosting

1. **Greenfield Laravel backend** — the mobile app defines the contract first; backend implements it. No existing API was available at scaffold time.
2. **Self-hosted on local device only** — no server URL prompt in the app. API defaults to `http://127.0.0.1:8000/api/v1` via `API_BASE_URL` dart-define.
3. **iOS critical alerts** — supported in the notification design with feature detection and graceful degradation until Apple entitlement is approved. Entitlement request is a store/review consideration (flagged for Phase 5).
4. **Stack is Flutter** — Dart / Riverpod / go_router / drift / fl_chart as specified in the build prompt.

## App behaviour

5. **`USE_MOCK_DATA` defaults to `true`** so the app runs standalone. Switch with `--dart-define=USE_MOCK_DATA=false` once a live API exists.
6. **Checks never run on device** — only the backend performs HTTP/ping/SSL/etc. “Check now” and “test check” are API calls.
7. **Mock seed size is 48 monitors** in Phase 1 for fast iteration. Phase 8 performance work will seed 500.
8. **Auth is device-local passcode only** — no email/password or server URL. First launch creates a 6-digit passcode stored as PBKDF2 hash in secure storage. Unlocking creates a local session for the mock/live repositories.
9. **Theme preference** is stored in `SharedPreferences` locally in Phase 1. Account-level sync of appearance settings is deferred until settings API is wired.
10. **Snake_case JSON** is the wire format in the API contract; Dart models use camelCase via `json_serializable` field rename (configured when live DTOs land). Phase 1 freezed `toJson` uses Dart field names for local/mock use.

## Platform / store flags

11. **Android notification channels** are immutable for sound/importance — channel IDs will be versioned (`uplert_{priority}_{sound}_vN`). Implementation in Phase 5.
12. **POST_NOTIFICATIONS** (Android 13+), exact alarms, and battery optimisation exemption prompts arrive with notification infrastructure.
13. **Apple Critical Alerts entitlement** and possibly **Time Sensitive** notifications require entitlement / capability setup.
14. **Certificate pinning** is opt-in for self-hosted, off by default, compile flag `ENABLE_CERT_PINNING`.
15. **Sound pack assets** are stubbed (`assets/sounds/.gitkeep`) until Phase 5; real `.caf` / Android `res/raw` files will be added then.

## Out of scope for Phase 1

- Drift SQLite cache schema (interfaces only; persistence in later phase)
- Dio client + interceptors
- Firebase project wiring
- Full charting, forms, security keypad, golden tests
- Paid dependencies (none introduced)
