# Uplert API Contract

Base URL (SaaS default): `https://api.uplert.app/v1`  
Self-hosted: `{serverUrl}/api/v1` (configurable in the app)

Auth: Bearer access token (`Authorization: Bearer <token>`). Refresh via rotating refresh tokens.

Content type: `application/json`  
Timestamps: ISO-8601 UTC  
IDs: opaque strings (ULID/UUID)

Error envelope:

```json
{
  "message": "Human readable summary",
  "code": "validation_failed",
  "errors": { "field": ["detail"] }
}
```

Pagination (list endpoints):

```json
{
  "data": [],
  "meta": { "page": 1, "page_size": 50, "total": 123, "has_more": true }
}
```

---

## Auth

### `POST /auth/login`
Body: `{ "email", "password", "device_name?" }`  
Response: `{ "user", "tokens": { "access_token", "refresh_token", "expires_at" } }`

### `POST /auth/token`
API-token login for self-hosted / CI-style access.  
Body: `{ "api_token", "device_name?" }`  
Response: same as login.

### `POST /auth/refresh`
Body: `{ "refresh_token" }`  
Response: new `tokens` (previous refresh token revoked).

### `POST /auth/logout`
Body: `{ "everywhere?: boolean" }`  
Revokes current refresh token, or all sessions when `everywhere` is true.

### `POST /auth/forgot-password`
Body: `{ "email" }`  
Always returns `204` (no account enumeration).

### `GET /auth/me`
Response: `user` (`id`, `email`, `name`, `plan`, `monitor_limit`, `monitor_usage`)

---

## Monitors

### `GET /monitors`
Query: `search`, `status[]`, `group_id`, `priority`, `tag`, `sort`, `page`, `page_size`  
`sort`: `status|name|response_time|uptime|priority|last_incident`

### `POST /monitors`
Body: monitor create payload (see Monitor schema).  
Server normalises URL (trim, lowercase host, default scheme for http/https types).

### `GET /monitors/{id}`

### `PATCH /monitors/{id}`

### `DELETE /monitors/{id}`

### `POST /monitors/{id}/pause`
Body: `{ "paused": true }`

### `POST /monitors/{id}/check`
Runs one check **on the server** and returns a `CheckResult`. Used by “test this check now” and manual refresh.

### `GET /monitors/{id}/checks`
Query: `from`, `to` (ISO-8601). Returns check results (may be downsampled server-side for large ranges; client may further apply LTTB).

### `GET /monitors/{id}/ssl`
Returns `SslInfo` or `404` when not applicable.

### `GET /monitors/summary`
Query: `range` = `24h|7d|30d|90d`  
Response: `{ total, up, down, degraded, paused, availability_percent, generated_at }`

### Live updates
`GET /monitors/stream` — SSE of `{ "type": "monitor.status", "monitor_id", "status", "response_time_ms", "checked_at" }`  
Fallback: client polls `GET /monitors/summary` + changed monitors at settings refresh interval.

---

## Groups & tags

### `GET /groups` / `POST /groups` / `PATCH /groups/{id}` / `DELETE /groups/{id}`
### `GET /tags` — distinct tag strings for the account

---

## Incidents

### `GET /incidents`
Query: `status`, `severity`, `monitor_id`, `from`, `to`, `page`, `page_size`

### `GET /incidents/{id}`

### `POST /incidents/{id}/acknowledge`
Body: `{ "note?" }`

### `POST /incidents/acknowledge`
Body: `{ "ids": ["..."] }` — bulk acknowledge

### `POST /incidents/{id}/resolve`
Body: `{ "root_cause_note?" }`

---

## Notification profiles & alert history

### `GET /notification-profiles` / `POST` / `PATCH /{id}` / `DELETE /{id}`

### `GET /alerts`
Query: `unread_only`, `type`  
Alert types: `went_down`, `recovered`, `degraded`, `ssl_expiring`, `ssl_invalid`, `domain_expiring`, `keyword_missing`, `unexpected_status_code`, `check_errored`, `maintenance_started`, `maintenance_ended`

### `POST /alerts/{id}/read`
### `DELETE /alerts` — clear history for current user/device scope

---

## Settings & devices

### `GET /settings` / `PATCH /settings`
Persists account-level preferences (quiet hours, default sounds by priority, etc.). Device-local preferences (theme, AMOLED, list density) may be patched here or kept local — see assumptions.

### `GET /devices` — active sessions / device tokens  
### `DELETE /devices/{id}`

### `POST /devices/register`
Body: `{ "token", "platform": "ios"|"android", "device_name?" }` — FCM registration

### `POST /settings/export` → JSON blob  
### `POST /settings/import` Body: exported JSON

### Integrations
### `GET /integrations` / `PUT /integrations/{type}`  
Types: `email`, `slack`, `discord`, `webhook`, `sms`, `telegram`  
### `POST /integrations/{type}/test` — send a test message

---

## Analytics

### `GET /analytics/uptime`
Query: `from`, `to`, `monitor_ids[]`  
Returns per-monitor uptime percentages for bar charts.

### `GET /analytics/response-times`
Query: `from`, `to`, `monitor_ids[]`  
Series suitable for multi-line charts (server may downsample).

### `GET /analytics/downtime-heatmap`
Query: `from`, `to` — hour × weekday matrix

### `GET /analytics/incidents-over-time`
### `GET /analytics/availability-distribution`
### `GET /analytics/percentiles`
### `GET /analytics/leaderboards` — slowest / least reliable

### `GET /analytics/export.csv` — same filters as above

---

## Schemas (canonical fields)

### Monitor
`id`, `name`, `url`, `monitor_type` (`http|https|keyword|ping|tcp_port|dns|ssl_expiry|heartbeat`), `http_method`, `request_headers`, `request_body`, `basic_auth` `{username,password}`, `expected_status_codes`, `keyword_must_contain`, `keyword_must_not_contain`, `timeout_seconds`, `follow_redirects`, `verify_ssl`, `check_interval_seconds` (allowed: 30, 60, 300, 900, 1800, 3600, 21600, 43200, 86400), `retries_before_down`, `priority` (`critical|high|normal|low`), `group_id`, `tags`, `is_paused`, `created_at`, `updated_at`, `maintenance_windows[]`, `notification_profile_id`, `sound_id`, `vibration_pattern`, `bypass_quiet_hours`, `repeat_until_acknowledged`, `degraded_threshold_ms`, `ssl_expiry_warning_days`, `domain_expiry_warning_days`, `notes`

Derived/read-only on detail/list: `current_status`, `last_response_time_ms`, `last_checked_at`, `next_check_at`, `uptime_percent_24h`

### CheckResult
`id`, `monitor_id`, `timestamp`, `is_up`, `status_code`, `response_time_ms`, `region`, `error_type`, `error_message`, `response_headers_snapshot`, `is_degraded`, `is_maintenance`

### Incident
`id`, `monitor_id`, `started_at`, `resolved_at`, `duration_seconds`, `cause`, `severity`, `status` (`open|acknowledged|resolved`), `acknowledged_by`, `acknowledged_at`, `root_cause_note`, `affected_regions`, `monitor_name?`

### NotificationProfile
`id`, `name`, `channels[]`, `escalation_rules[]` `{after_minutes, channels[]}`, `re_notify_interval_minutes`, `max_repeats`

### SslInfo / MonitorGroup / UserSettings / DeviceToken / AlertHistoryItem
Match the Flutter domain models in `lib/features/*/domain`.

---

## Push payload (data-only FCM)

The backend must send **data-only** messages so the app presents locally:

```json
{
  "type": "went_down",
  "monitor_id": "mon_001",
  "incident_id": "inc_abc",
  "priority": "critical",
  "sound_id": "siren",
  "title": "Checkout API is down",
  "body": "Unexpected status code 503",
  "bypass_quiet_hours": "true",
  "deep_link": "uplert://monitors/mon_001"
}
```

All values are strings in FCM data maps.

---

## HTTP status conventions

| Code | Meaning |
| --- | --- |
| 200/201/204 | Success |
| 400 | Validation |
| 401 | Missing/invalid access token |
| 403 | Forbidden |
| 404 | Not found |
| 409 | Conflict (e.g. duplicate) |
| 422 | Semantic validation |
| 429 | Rate limited (`Retry-After`) |
| 5xx | Server error — client retries with backoff |
