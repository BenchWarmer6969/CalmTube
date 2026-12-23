# ClearTV — Frontend-Only UI Patch for SmartTube

A minimal, frontend-only UI customization for Android TV built **strictly on top of upstream [`yuliskov/SmartTube`](https://github.com/yuliskov/SmartTube)**.

> **Attribution & Scope**: This repository contains **only frontend UI changes** (theme colors, borderless 16:9 card layout, minimal typography, title-only video player header, clean sidebar defaults, `ClearTV` display name, and original `ClearTV` launcher icons). No backend, YouTube API, playback engine, SponsorBlock, or networking logic is modified here — all core functionality is pulled directly from upstream `yuliskov/SmartTube`.

## What's Included
- `youtube-tv-ui.patch` — UI-only Git patch applied cleanly onto upstream `yuliskov/SmartTube`.
- `icons/` — Original `ClearTV` app icon (`320×320`), Android TV banner (`640×360`), and transparent logo (`180×180`).
- `.github/workflows/auto-build-ytui.yml` — Automated daily GitHub Actions workflow that pulls latest upstream SmartTube, applies `youtube-tv-ui.patch` + `icons/`, signs with your persistent keystore, and publishes an in-place update release (`smarttube_stable2.json` + `*universal*.apk`).
- `apply-and-build.ps1` — Optional local Windows build script.

## Enable Automatic In-Place Updates on Your TV (Zero Reinstall)
1. Push this repo to your GitHub account (e.g. `https://github.com/<YOU>/ClearTV`).
2. Generate one persistent release keystore (keep it backed up so Android TV always updates in-place):
   ```powershell
   keytool -genkey -v -keystore release.keystore -alias cleartv -keyalg RSA -keysize 2048 -validity 10000
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("release.keystore")) | Set-Clipboard
   ```
3. Add 4 **Repository Secrets** (**Settings → Secrets and variables → Actions**):
   - `KEYSTORE_BASE64` — base64 string of `release.keystore`
   - `KEYSTORE_PASSWORD` — keystore password
   - `KEY_ALIAS` — `cleartv`
   - `KEY_PASSWORD` — key password
4. Run **Build SmartTube (YouTube TV UI)** once from the **Actions** tab.
5. Install the release APK on your TV **once** — every future upstream SmartTube update rebuilds with the same signing key and delivers an in-app update right on your TV.

## Credits
- Core app & playback engine: [yuliskov/SmartTube](https://github.com/yuliskov/SmartTube)
