# TizenTube Cobalt — Low-RAM Edition (`armeabi-v7a`)

A tuned build of **[TizenTube Cobalt](https://github.com/reisxd/TizenTubeCobalt)** (`v2.0.3`, 32-bit `armeabi-v7a`) optimized for **Foxsky & 512 MB – 1 GB RAM Android TVs** (tested on a 475 MB usable RAM Foxsky `Hi3751` Android 9 TV).

> **Download APK:** Grab [`TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk`](https://github.com/TANUJDHAMA/tizentube-cobalt-lowram/releases/latest) from **[GitHub Releases](https://github.com/TANUJDHAMA/tizentube-cobalt-lowram/releases)** or directly from [`prebuilt/TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk`](prebuilt/TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk).

---

## What Changed vs. Stock `TizenTube Cobalt v2.0.3`

### 1. Eliminated the `"YouTube is not supported on this device"` Cold-Start Splash
- **Stock behavior:** On uncertified/low-RAM Android TV boards, Cobalt initially loads `https://www.youtube.com/tv` with the device's raw platform User-Agent, causing YouTube to briefly flash `"YouTube is not supported on this device"` (with the `yt.be/qr/tv-devices` QR screen) before `TizenTube`'s userscript injects `SetUserAgent` and reloads.
- **Fix ([`CommandLineOverrideHelper.smali`](modified-smali/dev/cobalt/coat/CommandLineOverrideHelper.smali)):** Injects `--enable-h5vcc-settings=user_agent_override=Mozilla/5.0 (Linux, Android 10) Cobalt/25.lts.30.1034958-gold (unlike Gecko) v8/8.8.278.17-jit gles Starboard/15, Sony_ATV_sdm845_13140765/52.1.C.0.268 (KDDI, SOV38) com.google.android.youtube.tv/5.30.301` right at Cobalt startup before the first HTTP request.

### 2. V8 JavaScript Heap & Bytecode Tuning ([`JavaSwitches.smali`](modified-smali/dev/cobalt/util/JavaSwitches.smali), [`CommandLineOverrideHelper.smali`](modified-smali/dev/cobalt/coat/CommandLineOverrideHelper.smali))
| Setting | Stock `v2.0.3` | Low-RAM `v2.0.3` | Why |
|---|---|---|---|
| `--max-old-space-size` | `512` MB | **`160` MB** | Stock cap exceeded total TV RAM (`475` MB), causing kswapd/LMK hangs |
| `--initial-old-space-size` | `64` MB | **`32` MB** | Lower baseline footprint while avoiding excessive startup GC pauses |
| Pooled V8 pages | `--no-decommit-pooled-pages` | **Decommit enabled** | Allows V8 to return freed heap pages back to the OS |
| Bytecode flushing | Off | **`--flush-bytecode` + `--bytecode-old-time=15`** | Reclaims cold JS bytecode after 15s (keeps Sparkplug JIT enabled for fast startup) |

### 3. GPU, Compositor, Image & HTTP Cache Limits ([`CommandLineOverrideHelper.smali`](modified-smali/dev/cobalt/coat/CommandLineOverrideHelper.smali))
- **GPU memory cap:** `--force-gpu-mem-available-mb` reduced from `64` MB → **`32` MB**
- **Raster worker threads:** `--num-raster-threads` reduced from `2` → **`1`**
- **Image decode cache:** `LimitImageDecodeCacheSize:mb/8` (down from `24` MB) + `--cc-image-cache-limit-mbs=8`, `--cc-image-cache-limit-items=96`, `--decoded-image-working-set-budget-bytes=8388608`, `--enable-scaling-clipped-images`
- **HTTP disk/mem cache cap:** `--max-http-cache-size=12582912` (`12` MB)
- **Compositor tiles & GLES stability:** `SmallerInterestArea:size_in_pixels/2048/reclaim_delay_s/8`, `--disable-gpu-memory-buffer-compositor-resources` (eliminated `GLES2DecoderPassthroughImpl` / `RasterDecoderImpl: Context lost during MakeCurrent` errors on Mali GLES), `--defer-v8-code-cache-write`

### 4. Foreground Memory Reclaim & Overhead Removal
- **Active low-memory reclaim:** Added `--allow-critical-memory-pressure-handling-in-foreground`, `EvictMemoryCacheOnCriticalMemoryPressure`, `CobaltEnableModerateMemoryPressure`, `CobaltMemoryPressureCooldown:cooldown-seconds/5`, `AreaBasedVideoBufferBudget`, `CobaltMmapFontCache`, and disabled `LessAggressiveParkableString` (enables 2s foreground string compression).
- **Perfetto tracing disabled ([`CobaltActivity.smali`](modified-smali/dev/cobalt/coat/CobaltActivity.smali)):** Skips manifest `cobalt.ENABLE_FEATURES` (`EnablePerfettoSystemTracing`) and adds `EnablePerfettoSystemTracing` to `--disable-features`.
- **Google Play Advertising ID disabled ([`AdvertisingId.smali`](modified-smali/dev/cobalt/coat/AdvertisingId.smali)):** `AdvertisingId.refresh()` returns immediately so Cobalt does not wake up Google Play Services (`AdvertisingIdService`) solely for ad tracking IDs.
- **Same upstream identity (`versionName="2.0.3"`):** Preserves exact upstream `2.0.3` version reporting so `userScript.js` never shows a false update popup.

---

## Measured Before vs. After (on Foxsky `475 MB` Hi3751 Android 9 TV)

| Metric (`dumpsys meminfo`) | Stock `v2.0.3` (idle UI) | Low-RAM `v2.0.3` (cold load) | Low-RAM `v2.0.3` (after active `1080p` VP9 + UI) |
|---|---|---|---|
| **Total PSS** | `161 MB` | **`116 MB`** | **`129–147 MB`** |
| **Private Dirty** | `96 MB` | **`48 MB`** | **`75–80 MB`** |
| **`Unknown` (V8 + native allocs)** | `86.7 MB` | **`36.6 MB`** | **`66.7 MB`** |
| **Mali GLES `Context lost` errors** | Frequent on exit/switch | **None** | **None** |
| **Startup unsupported-device screen** | Flashes ~1s on cold start | **Eliminated** | **Eliminated** |

---

## Installation

> **Note:** Because this APK is re-signed with a custom key, uninstall the upstream-signed `io.gh.reisxd.tizentube.cobalt` first (or back up `/data/data/io.gh.reisxd.tizentube.cobalt/app_content_shell` via `adb root` if keeping your YouTube login).

```powershell
adb uninstall io.gh.reisxd.tizentube.cobalt
adb install prebuilt\TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk
adb shell cmd package compile -m speed-profile -f io.gh.reisxd.tizentube.cobalt
```

If you are running on a **Foxsky 512 MB (`Hi3751`) TV**, also check **[foxsky-appletv-tv](https://github.com/TANUJDHAMA/foxsky-appletv-tv)** (`scripts/tune-ram.ps1`) for OS-level `topapp` cgroup (`170M` → `320M`), `zRAM`, and `minfree` tuning.

---

## Rebuilding From Upstream Stock APK

Place `apktool.jar` (v3.0.3+), Android SDK `build-tools` (`zipalign`, `apksigner`), and run:

```powershell
.\scripts\build-lowram-apk.ps1
```

It fetches stock `TizenTubeCobalt v2.0.3` (`cobalt-arm.apk`), decodes smali (`-r`), overlays [`modified-smali/`](modified-smali/), rebuilds, aligns (`zipalign -p 4`), and signs the output APK.

---

## Repository Contents
- `prebuilt/TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk` — Ready-to-install tuned APK
- `patches/tizentube-cobalt-lowram.diff` — Complete unified diff against stock `v2.0.3` smali
- `modified-smali/` — Patched `JavaSwitches.smali`, `CommandLineOverrideHelper.smali`, `CobaltActivity.smali`, and `AdvertisingId.smali`
- `scripts/build-lowram-apk.ps1` — Reproducible patch + align + sign script

## Upstream & License
- Upstream project: [`reisxd/TizenTubeCobalt`](https://github.com/reisxd/TizenTubeCobalt) (Apache License 2.0 / Chromium Cobalt BSD-3)
- Upstream Cobalt source files modified in bytecode: `JavaSwitches.java`, `CommandLineOverrideHelper.java`, `CobaltActivity.java`, `AdvertisingId.java`
