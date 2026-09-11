# App Store listing (iOS)

Use this draft when submitting to App Store Connect.

## App name
Uplert

## Subtitle
Uptime alerts that reach you instantly

## Promotional text
Know the moment your sites go down — with rich monitor detail, incident timelines, and configurable alerts.

## Description
Uplert is a mobile companion for website and service uptime monitoring. Configure monitors on your self-hosted backend, receive push notifications when something breaks, and investigate incidents from your phone.

**Features**
- Dashboard with live monitor status, search, and filters
- Monitor detail with response time charts and SSL expiry
- Incident inbox with acknowledge and resolve workflows
- Analytics overview with uptime and incident frequency
- Alerts history with deep links to monitors and incidents
- Device passcode and biometric unlock for operator accounts
- Light, dark, and AMOLED themes

Uplert does not run checks on your device. All monitoring runs on your server.

## Keywords
uptime,monitoring,alerts,devops,status,ssl,incident,website,server,self-hosted

## Support URL
https://uplert.app/support

## Marketing URL
https://uplert.app

## Privacy policy URL
https://uplert.app/privacy

## Category
Primary: Developer Tools  
Secondary: Business

## Age rating
4+

## Review notes
- Demo passcode: create any 4-digit code on first launch
- Mock data mode is enabled in dev/staging builds (`USE_MOCK_DATA=true`)
- Push notifications use local delivery by default; enable FCM with `--dart-define=FCM_CONFIGURED=true` when Firebase is wired
- Apple Critical Alerts entitlement not yet requested
