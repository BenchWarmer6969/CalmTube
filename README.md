# CalmTV â€” Frontend-Only UI Patch for SmartTube

A calm, minimal, uncluttered TV video player UI built **strictly on top of upstream [`yuliskov/SmartTube`](https://github.com/yuliskov/SmartTube)**.

> **Attribution & Scope**: Unofficial frontend-only UI patch for SmartTube â€” not affiliated with Google or YouTube. Contains **only frontend UI changes** (`#0F0F0F` dark canvas, borderless 16:9 cards, minimal typography, title-only video player header, simplified 4-item Playback settings + `Advanced settings` submenu, clean sidebar defaults, `CalmTV` startup splash screen, `CalmTV` display name, and original TV+play icons). All backend, YouTube API, playback, SponsorBlock, and update-checker logic comes straight from upstream `yuliskov/SmartTube`.

## What's Included
- `calmtv-ui.patch` â€” UI-only Git patch applied cleanly onto upstream `yuliskov/SmartTube`.
- `icons/` â€” Original `CalmTV` app icon (`320Ã—320`), Android TV banner (`640Ã—360`), and transparent logo (`180Ã—180`).
- `.github/workflows/auto-build-calmtv.yml` â€” Automated daily GitHub Actions workflow that pulls latest upstream SmartTube, applies `calmtv-ui.patch` + `icons/`, signs with your persistent keystore, and publishes an in-place update release (`smarttube_stable2.json` + `*universal*.apk`).
- `apply-and-build.ps1` â€” Optional local Windows build script.

## Enable Automatic In-Place Updates on Your TV (Zero Reinstall)
1. Push this repo to GitHub (e.g. `https://github.com/<YOU>/CalmTV`).
2. Generate one persistent release keystore (keep it backed up â€” this lets Android TV update in-place forever):
   ```powershell
   keytool -genkey -v -keystore release.keystore -alias calmtv -keyalg RSA -keysize 2048 -validity 10000
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("release.keystore")) | Set-Clipboard
   ```
3. Add 4 **Repository Secrets** (**Settings â†’ Secrets and variables â†’ Actions**):
   - `KEYSTORE_BASE64` â€” base64 string of `release.keystore`
   - `KEYSTORE_PASSWORD` â€” keystore password
   - `KEY_ALIAS` â€” `calmtv`
   - `KEY_PASSWORD` â€” key password
4. Run **Build CalmTV (Safe UI-Preserving Updates)** once from the **Actions** tab.
5. Install the release APK on your TV **once** â€” every future upstream SmartTube update rebuilds with the same signing key and pushes an in-app update right to your TV.

## Credits
- Core app & playback engine: [yuliskov/SmartTube](https://github.com/yuliskov/SmartTube) (MIT License)
