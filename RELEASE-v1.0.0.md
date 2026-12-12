# Vodka-RDNA4 v1.0.0 — Official AMD RDNA 4 Release

The first regular release of Vodka-RDNA4 by **tolico**, based on Vodka and Vodka-RDNA. This release focuses on accessible AMD Radeon configuration and compatibility, particularly RDNA 4, with a native Windows launcher.

## Highlights
- Native Windows x64 launcher (V8), dark/red interface and automatic AMD GPU detection.
- Performance, Balanced, Quality and Maximum Quality presets; restore graphics defaults.
- Configurable resolution, FSR quality, frame generation (Off / 2x), ray tracing, texture detail and other graphics settings.
- Portuguese (Brazil) and English launcher interface, with 13 independent game language options.
- Skip-intro option, red F9 overlay accent, persistent settings, file-based logs and automatic minimize/restore.
- Original upstream AMD shader and pipeline compatibility workarounds retained, including the original eight-worker cap.
- Portable distribution and configurable cache and save locations.

## AMD compatibility
This fork integrates existing AMD compatibility work from Vodka-RDNA rather than claiming new shader compiler fixes. Its own contributions focus on the launcher, configuration, diagnostics and release workflow. Development reference: Radeon RX 9060 XT 16 GB, Ryzen 5 5600X, 32 GB RAM, Windows 11 x64. This is not a minimum specification or a guarantee of compatibility across all RX 9000 GPUs.

## Installation
1. Download the Windows x64 ZIP and verify its SHA-256 checksum.
2. Extract to a writable folder and install any required dependencies according to BUILD.md.
3. Open `Vodka-Launcher.exe` and select your own game directory and preferred settings.
4. Save and launch. Initial shader/pipeline compilation may take time.

## Known limitations
- Compatibility remains experimental; regular release status does not imply complete stability validation.
- FSR 4 availability depends on the driver and runtime. Frame generation is limited to Off / 2x.
- No measured FPS improvement is claimed. Full eight-worker gameplay validation and broader GPU coverage remain unconfirmed.
- Skip intro does not guarantee automatic loading of a save.
- Game files are not included.

## Credits
- [Vodka / skuza-oss](https://github.com/skuza-oss/vodka)
- [Vodka-RDNA / VGLALALA](https://github.com/VGLALALA/vodka-rdna)
- larp contributors
- **tolico** — fork, launcher customization and release integration.

---

## Português (Brasil)
Primeira versão oficial regular do Vodka-RDNA4, com foco em compatibilidade AMD RDNA 4 e facilidade de configuração. Inclui launcher V8 nativo, detecção Radeon, tema escuro/vermelho, presets gráficos, restauração de padrões, FSR, FG desligado/2x, opções de ray tracing, 13 idiomas do jogo, interface PT-BR/EN, opção de pular introdução, overlay F9 vermelho, configurações persistentes, logs em arquivo e minimização automática. Preserva as correções AMD herdadas do Vodka-RDNA e o limite original de oito workers.

**Instalação:** baixe o ZIP, confira o SHA-256, extraia, instale as dependências necessárias conforme BUILD.md e execute `Vodka-Launcher.exe`. Selecione seus próprios arquivos do jogo.

**Limitações:** compatibilidade ainda experimental, FSR 4 dependente do driver/runtime, FG 4x indisponível, sem ganhos de FPS comprovados ou validação completa de jogabilidade com oito workers. Pular a intro não garante carregamento automático de save. Não inclui o jogo.

Créditos: skuza-oss, VGLALALA, colaboradores do larp e tolico.
