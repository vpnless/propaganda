---
icon: lucide/list-checks
---

# Project and release status

This page tracks the current VPNLESS repos and delivery status.

## Core repos

| Repository | Purpose | Status |
| --- | --- | --- |
| `vpnless/vpnless` | VPNLESS Caddy-based server and VPNLESS CLI | Active |
| `vpnless/vpnless-android` | Android app with push notifications for device auth and attack alerts | Work in progress, not uploaded |
| `vpnless/vpnless-web-extension` | Firefox/Chromium MV3 extension for security and troubleshooting | Complete, not uploaded |

## Forked apps

| Fork | Status | Notes |
| --- | --- | --- |
| `jellyfin-android-vpnless` | Done, not uploaded | Awaiting publication pipeline |
| `jellyfin-androidtv-vpnless` | Not started | Planned |
| `homeassistant-vpnless` | Not started | Planned |
| `immich-vpnless` | Not started | Planned |

## Daily upstream update pipeline

The propaganda site will include a daily automation job that proves VPNLESS forks stay in sync with upstream APKs:

1. Check upstream release feeds/APK artifacts for each fork target
2. Compare discovered version and checksum against last published VPNLESS fork build
3. If a new source APK appears, trigger rebuild for the corresponding fork
4. Run automated tests and signing verification
5. Publish new VPNLESS fork artifact and update changelog metadata
6. Refresh this site status page with current upstream version and fork version

## Transparency goal

Every forked app row should make it obvious to users that VPNLESS is current with upstream releases, including:

- Last upstream version detected
- Last fork version published
- Time since last successful pipeline run
- Build/test/publish pass/fail badge
