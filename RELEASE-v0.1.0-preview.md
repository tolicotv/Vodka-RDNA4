# Vodka-RDNA4 v0.1.0-preview — Launcher V8

First proposed public preview of tolico's AMD-focused fork, based on Vodka-RDNA.

## Highlights
- Native EXE launcher, compact dark/red UI and AMD GPU detection.
- Live PT-BR/English UI, 13 independent game language choices.
- Graphics presets, reset defaults, FSR quality and FG off/2x.
- Skip intro, red F9 overlay accent, saved settings, silent launch and file logs.
- Original upstream AMD shader workarounds and eight-worker cap retained.

## Known limitations
Experimental; final eight-worker build and all launcher options require Windows validation. Earlier successful startup used two workers. No measured performance gain is claimed. FSR 4 depends on driver/runtime; 4x FG unavailable. First-start compilation can take time. No game files included.

## Downloads (attach only after building and checking)
- `Vodka-RDNA4-v0.1.0-preview-win64.zip` — portable application.
- `SHA256SUMS.txt` — archive checksum.
- Corresponding source at this release tag, including launcher and build scripts.

Extract, verify checksum, install missing dependencies per BUILD.md, open Vodka-Launcher.exe and select your own game directory. See README for requirements and credits.

---

## Português (Brasil)
Primeira prévia pública proposta, com launcher V8 em EXE, tema escuro/vermelho, detecção AMD, interface bilíngue, 13 idiomas do jogo, presets, restauração de padrões, FG 2x, opção de pular intro, overlay vermelho, logs ocultos e configurações persistentes. Mantém as correções AMD e oito workers originais do upstream.

Experimental: a build final com oito workers ainda requer validação. Não há ganho de FPS medido. FG 4x indisponível. Extraia, confira SHA-256, instale dependências ausentes e abra Vodka-Launcher.exe. Não inclui o jogo. Créditos: skuza-oss, VGLALALA, larp e tolico.
