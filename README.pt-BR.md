# Vodka-RDNA4

**Compatibilidade AMD Radeon · Fork by: tolico**

[English](README.md) | Português (Brasil)

Projeto comunitário independente baseado no [Vodka-RDNA](https://github.com/VGLALALA/vodka-rdna), derivado do [Vodka](https://github.com/skuza-oss/vodka) e da camada de compatibilidade larp. O foco é executar a versão Xbox Series de GTA VI no Windows com placas AMD, especialmente RDNA 4 / RX 9000, usando arquivos do jogo obtidos legalmente pelo usuário.

> Experimental. Não é um port oficial nem possui vínculo com Rockstar, Take-Two ou AMD. Não inclui arquivos do jogo, saves, caches, SDKs proprietários ou pacotes de shaders de substituição.

## Estado de compatibilidade

Hardware de desenvolvimento: RX 9060 XT 16 GB, Ryzen 5 5600X, 32 GB RAM e Windows 11. O usuário relatou que o jogo deixou de fechar em uma execução anterior com dois workers. A versão final restaura o limite original de oito workers; sua estabilidade ainda precisa ser confirmada. Não há benchmark que comprove ganho de FPS ou suporte universal a RDNA 4. O teste upstream em RX 7900 XTX não é um teste deste fork.

## Correções AMD herdadas

- Handles de consultas de tamanho restritos a buffers, evitando falha documentada do compilador AMD em três shaders de resolução de ray tracing.
- Fences BVH, índices de descritores da primeira lane e coerência UAV.
- Operações inteiras simplificadas, variantes Wave32 e tratamento de descarte de pixels.
- Heap de descritores limitado e prepass de vidro desativado.
- Limite original de oito workers AMD, sem redução adicional.

Essas correções são do Vodka-RDNA e seus antecessores, não novas correções de compilador desenvolvidas neste fork.

## Novidades do fork

- Launcher C# Windows Forms em EXE, tema escuro/vermelho, ícone próprio, três colunas e identificação automática da GPU AMD.
- Interface PT-BR/EN em tempo real e seletor independente com 13 idiomas do jogo (dependentes dos arquivos instalados).
- Resolução, perfil Series X/S, limite de FPS, FSR e qualidade, FG desligado/2x, RT, texturas, distância de desenho, nitidez, pedestres, tráfego, Anti-Lag 2, HDR e modo de janela.
- Presets Desempenho, Equilibrado, Qualidade e Qualidade máxima, personalização e restauração de padrões gráficos.
- Opção de pular introdução e destaque vermelho #EF4444 no overlay.
- Diretórios de jogo, saves e cache; perfil persistente; execução sem console visível, logs em arquivo e minimização/restauração automática.
- Gerador Release otimizado com alvo de CPU opcional, sem alterar a política original de workers.

FSR 4 depende do runtime e driver. FG 4x não é suportado. Desligar RT pode comprometer iluminação. Presets não garantem FPS.

## Requisitos e instalação

Windows 10/11 x64, CPU AVX2/x86-64-v3, GPU AMD com D3D12, Shader Model 6.6 e RT por hardware, driver compatível, runtimes Agility SDK, FidelityFX e SDL3, e arquivos próprios do jogo. 32 GB RAM e 16 GB VRAM são a configuração de desenvolvimento, não mínimos comprovados.

1. Extraia a release em pasta gravável fora do jogo e do código-fonte.
2. Confira o SHA-256 do ZIP.
3. Instale dependências ausentes pelo script upstream (veja BUILD.md).
4. Abra `Vodka-Launcher.exe`, selecione a pasta que contém `game_scarlett_master.exe`, configure saves/cache externos e clique em Salvar e Jogar.
5. Aguarde a compilação inicial. Em caso de falha, preserve o cache e envie logs sanitizados de `logs/`.

Sugestão inicial: 1080p, Series X, FSR Quality, limite de 30 FPS e FG desligado. Ajuste após confirmar estabilidade.

## Créditos e licença

skuza-oss (Vodka), VGLALALA (Vodka-RDNA e correções AMD), colaboradores do larp e autores de bibliotecas; tolico (personalização do fork, launcher e integração da release).

O workspace upstream declara GPL-3.0-or-later. Preserve LICENSE original, avisos de copyright, licenças de terceiros e disponibilize o código correspondente aos binários. Veja [BUILD.md](BUILD.md) e [CONTRIBUTING.md](CONTRIBUTING.md).
