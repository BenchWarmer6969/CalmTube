<div align="center">

<img src="icons/app_banner.png" alt="CalmTube Banner" width="520" />

# CalmTube

**A calm, minimal, frontend-only UI patch for Android TV.**  
*Zero clutter. Zero backend forks. Safe, automated in-place updates.*

[![Build CalmTube](https://github.com/BenchWarmer6969/CalmTube/actions/workflows/auto-build-calmtv.yml/badge.svg)](https://github.com/BenchWarmer6969/CalmTube/actions/workflows/auto-build-calmtv.yml)
[![Latest Release](https://img.shields.io/github/v/release/BenchWarmer6969/CalmTube?label=release&color=ff5252)](https://github.com/BenchWarmer6969/CalmTube/releases/tag/latest)
[![Platform: Android TV](https://img.shields.io/badge/platform-Android%20TV-0f0f0f.svg)](#install)

<br/>

[**Download Latest APK**](https://github.com/BenchWarmer6969/CalmTube/releases/tag/latest) Ã‚Â· [**Workflow Runs**](https://github.com/BenchWarmer6969/CalmTube/actions) Ã‚Â· [**Report a Conflict**](https://github.com/BenchWarmer6969/CalmTube/issues)

</div>

---

## Overview

**CalmTube** is an unofficial, **frontend-only** UI customization applied strictly on top of upstream [`yuliskov/SmartTube`](https://github.com/yuliskov/SmartTube).

All core functionality Ã¢â‚¬â€ video extraction, playback engine, SponsorBlock, accounts, and networking Ã¢â‚¬â€ comes **100% unmodified** from upstream SmartTube. This repository stores only the visual patch (`calmtv-ui.patch`), original `CalmTube` artwork, and the automated release pipeline.

> Not affiliated with, endorsed by, or sponsored by Google or YouTube.

---

## Key UI Improvements

| Area | What Changed |
| :--- | :--- |
| **Visual System** | Unified `#0F0F0F` dark canvas, minimal `sans-serif` typography (`14sp`/`11sp`), rounded pill badges |
| **Home & Browse** | Big 16:9 (`272Ãƒâ€”153dp`) borderless cards, crisp `3dp` white focus ring, top-right profile icon, single working Search orb |
| **Sidebar** | Clean defaults (Home, Shorts, Music, Channels, Subscriptions, History, Playlists, Settings); extra categories hidden but toggleable |
| **Video Player** | Compact `16sp` title-only header (channel/views/likes hidden), soft `#0F0F0F` vignette, `#FF0000` scrubber + `#80FFFFFF` buffer track |
| **Playback Settings** | Simplified 4-item dark drawer (`Video formats`, `Audio language`, `Video zoom`, `Sleep timer`) + **`Ã¢Å¡â„¢ Advanced settings`** submenu |
| **Branding & Launch** | Original `CalmTube` TV-frame + play artwork and instant `#0F0F0F` startup splash screen |

---

## Automated Update Pipeline

Every day at **04:00 UTC**, GitHub Actions pulls the latest upstream `yuliskov/SmartTube` and protects your TV with **3 strict safety gates** before publishing:

```mermaid
flowchart LR
    A[Upstream SmartTube] --> B[Gate 1: Strict Patch Check]
    B -->|Clean| C[Gate 2: Lock Updater URL]
    B -->|Conflict| X[Abort + Auto-Open Issue]
    C --> D[Signed Release Build]
    D --> E[Gate 3: APK & JSON Verify]
    E -->|Valid| F[Publish GitHub Release]
    F --> G[In-Place Update on TV]
```

- **Gate 1 Ã¢â‚¬â€ Clean UI Patch**: Runs `git apply --check --ignore-whitespace`. If upstream conflicts with even one line, the build **aborts** and opens a deduplicated GitHub Issue Ã¢â‚¬â€ your TV stays safely on your last working `CalmTube` build.
- **Gate 2 Ã¢â‚¬â€ Updater Lock**: Rewrites both `stbeta` and `ststable` update manifests to point exclusively to this repo so your TV never accidentally pulls a stock UI APK.
- **Gate 3 Ã¢â‚¬â€ Integrity Check**: Confirms the signed `*universal*.apk` is present (`> 10 MB`) and validates `smarttube_stable2.json` before publishing.

---

## Install

1. Download **`calmtube_universal.apk`** from the [**Latest Release**](https://github.com/BenchWarmer6969/CalmTube/releases/tag/latest) *(ignore `smarttube_stable2.json` Ã¢â‚¬â€ your TV's in-app updater reads it automatically)*.
2. Install it on your Android TV **once**.
3. Every future update installs **in-place** directly inside CalmTube Ã¢â‚¬â€ no uninstalling, no data loss, and your `CalmTube` UI stays intact.

---

## Repository Structure

```text
CalmTube/
Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ .github/workflows/
Ã¢â€â€š   Ã¢â€â€Ã¢â€â‚¬Ã¢â€â‚¬ auto-build-calmtv.yml   # Daily CI build, 3 safety gates & conflict Issue alerts
Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ icons/
Ã¢â€â€š   Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ app_banner.png          # Android TV launcher banner (640Ãƒâ€”360)
Ã¢â€â€š   Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ app_icon.png            # App icon (320Ãƒâ€”320)
Ã¢â€â€š   Ã¢â€â€Ã¢â€â‚¬Ã¢â€â‚¬ app_logo.png            # Transparent logo (180Ãƒâ€”180)
Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ calmtv-ui.patch             # Frontend-only patch applied to upstream SmartTube
Ã¢â€Å“Ã¢â€â‚¬Ã¢â€â‚¬ apply-and-build.ps1         # Optional local Windows build helper
Ã¢â€â€Ã¢â€â‚¬Ã¢â€â‚¬ README.md
```

<details>
<summary><b>Self-Hosting Your Own Fork</b></summary>

<br/>

1. Fork this repository to your GitHub account.
2. Generate one persistent signing keystore (keep it backed up privately so Android TV always updates in-place):
   ```powershell
   keytool -genkey -v -keystore release.keystore -alias calmtv -keyalg RSA -keysize 2048 -validity 10000
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("release.keystore")) | Set-Clipboard
   ```
3. Add 4 **Repository Secrets** under **Settings Ã¢â€ â€™ Secrets and variables Ã¢â€ â€™ Actions**:
   - `KEYSTORE_BASE64` Ã¢â‚¬â€ base64-encoded `release.keystore`
   - `KEYSTORE_PASSWORD` Ã¢â‚¬â€ keystore password
   - `KEY_ALIAS` Ã¢â‚¬â€ `calmtv`
   - `KEY_PASSWORD` Ã¢â‚¬â€ key password
4. Run **Build CalmTube (Safe UI-Preserving Updates)** once from the **Actions** tab.

</details>

---

## Credits

Built on [**yuliskov/SmartTube**](https://github.com/yuliskov/SmartTube).
