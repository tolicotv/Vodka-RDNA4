# Vodka-RDNA4

**AMD-focused compatibility fork · Fork by: tolico**

[Português (Brasil)](README.pt-BR.md) | English

Vodka-RDNA4 is an independent community project based on [Vodka-RDNA](https://github.com/VGLALALA/vodka-rdna), itself based on [Vodka](https://github.com/skuza-oss/vodka) and the larp compatibility layer. It targets AMD Radeon GPUs, particularly RDNA 4 / RX 9000, for running the Xbox Series version of GTA VI on Windows using your own legally obtained game files.

> Experimental software. Not an official PC port, not affiliated with Rockstar Games, Take-Two or AMD. No game files, saves, caches, proprietary SDKs or replacement shader packs are included in this repository.

## Compatibility and status

Development hardware: Radeon RX 9060 XT 16 GB, Ryzen 5 5600X, 32 GB RAM, Windows 11. The user reported that the game stopped closing during an earlier development run with two pipeline workers. The final configuration restores the original upstream eight-worker cap; stability of that final configuration has not been established. No measured FPS improvement or universal RDNA 4 compatibility is claimed. Upstream reports successful testing on RX 7900 XTX (RDNA 3); that is not a benchmark of this fork.

## AMD rendering foundation (inherited)

The following fixes are inherited from Vodka-RDNA, not newly authored RDNA 4 compiler fixes:

| Upstream AMD workaround | Purpose |
|---|---|
| Buffer-only size-query handles | Avoid a documented AMD compiler crash in three RT resolve shaders |
| BVH fences | Synchronize acceleration-structure construction |
| First-lane descriptor indices | Improve descriptor-index compatibility |
| Coherent UAV views | Preserve memory coherence across barriers |
| Plain integer operations and Wave32 forms | Avoid problematic shader translations |
| Pixel-kill handling | Improve foliage rendering compatibility |
| Bounded view heap and disabled glass prepass | Avoid known rendering issues |
| Original AMD pipeline worker cap (8) | Preserve upstream scheduling policy |

## What this fork adds

- Native C# Windows Forms launcher with custom icon, compact dark/red three-column layout and automatic AMD GPU name detection.
- Live Portuguese (Brazil)/English interface switching, independent of game language; 13 game language choices (availability depends on installed game assets).
- Pre-launch resolution, Series X/S profile, FPS cap, FSR quality, FSR frame generation off/2x, ray tracing, texture detail, draw distance, sharpening, crowd and traffic density, Anti-Lag 2, HDR and window mode controls.
- Performance, Balanced, Quality and Maximum Quality presets; manual customization and reset of graphics defaults.
- Skip intro option and red overlay accent (`#EF4444`).
- Separate game, save and cache paths; persistent profile; direct EXE launch without a visible terminal, file logs and automatic minimize/restore.
- Release build scripts with optional CPU target, release optimization and original AMD worker policy. These are not measured GPU performance improvements.

FSR 4 availability depends on the runtime and driver. FSR 4x frame generation is not supported by this integration. Disabling RT may affect lighting. Presets are starting points, not guaranteed FPS targets.

## Requirements

Windows 10/11 x64; AVX2/x86-64-v3 CPU; AMD GPU supporting D3D12, Shader Model 6.6 and hardware ray tracing; compatible AMD driver; DirectX 12 Agility SDK, FidelityFX and SDL3 runtimes; your own game files. 32 GB RAM and 16 GB VRAM are the development configuration, not proven minimums.

## Installation

1. Extract the Windows release to a writable folder outside the source and game directories.
2. Verify SHA256SUMS.txt against the downloaded ZIP.
3. Install any missing runtimes using the supplied upstream runtime script (see BUILD.md). Obtain replacement shaders from the upstream source using that script, not from this repository.
4. Open `Vodka-Launcher.exe`, select the folder containing `game_scarlett_master.exe`, choose external cache and save paths, configure graphics, and click Save and Play.
5. Allow first-start shader/pipeline compilation to finish. It may take considerable time. If a crash occurs, preserve the cache and report logs; do not repeatedly reset the driver.

Start with 1080p, Series X, FSR Quality, 30 FPS cap and FG off; adjust after confirming stability. Logs are saved in `logs/`. Do not upload game files, dumps containing private data, saves or caches.

## Build and contribution

See [BUILD.md](BUILD.md). Report GPU, driver, CPU, RAM, Windows version, release, graphics settings, whether cache is warm, and sanitized logs. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits and license

- skuza-oss — Vodka.
- VGLALALA — Vodka-RDNA and AMD compatibility work.
- larp contributors and third-party component authors — underlying compatibility layer and libraries.
- tolico — fork customization, launcher and release integration.

Upstream workspace declares GPL-3.0-or-later. Preserve the original LICENSE, copyright notices, third-party licenses and corresponding source for distributed binaries. See BUILD.md for packaging precautions. Game and vendor components retain their respective rights.
