# Build and publication / Compilação e publicação

Fork https://github.com/VGLALALA/vodka-rdna on GitHub to preserve history. Clone your fork. Keep original LICENSE, notices and upstream README (rename it README.upstream.md before replacing). Put the five V8 builder files under `rdna4-builder/` in the fork. Copy the documentation files from this package into the repository root.

Use Windows with Rust toolchain specified in rust-toolchain.toml, MSVC C++ build tools and Windows SDK, PowerShell and .NET Framework 4.x C# compiler. Build from a clean upstream checkout, not a source archive missing third-party files.

```powershell
Set-Location C:\Games\Vodka-RDNA
powershell -NoProfile -ExecutionPolicy Bypass -File .\rdna4-builder\Gerar-Release.ps1 -Source "$PWD" -Destination "C:\Games\Vodka-RDNA4-Public-Build" -Cpu x86-64-v3
```

The builder downloads runtimes and replacement shaders for local use. **Do not publish that output folder wholesale.** Audit redistribution permissions for every DLL, runtime, shader, pipeline data and third-party file. Exclude replacement shaders, game-derived data, proprietary SDKs, caches, saves, logs, personal profiles and unverified third-party binaries. Preserve all required notices. Supply only binaries you may redistribute and provide exact corresponding source under the release tag. If rights are unclear, publish source and builder only until resolved.

For a minimal public portable archive, stage your compiled executables, original LICENSE, required notices, documentation and upstream runtime installer scripts (including shader-pack.sha256). Users can install dependencies locally:

```powershell
Set-Location C:\Games\Vodka-RDNA4-Release
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\get-runtimes.ps1 -Destination "$PWD" -Components Shaders,D3D12,FSR,SDL3
```

Validate the staged archive on a clean Windows installation before publishing: launcher opens, paths work, all options map correctly, language switching, intro, overlay, FSR, logs, minimize/restore, cold/warm cache startup with original workers. Verify no personal paths or data are distributed. Document actual GPU/driver results. Do not claim tests not performed.

After auditing a staging directory, create the ZIP and checksum:

```powershell
$stage = 'C:\Games\Vodka-RDNA4-Public-Staging'
$zip = 'C:\Games\Vodka-RDNA4-v0.1.0-preview-win64.zip'
Compress-Archive -Path "$stage\*" -DestinationPath $zip -Force
$hash = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLowerInvariant()
"$hash  $([IO.Path]::GetFileName($zip))" | Set-Content C:\Games\SHA256SUMS.txt -Encoding ASCII
```

Commit source and documentation, tag the exact source used for the build, and create a GitHub pre-release. Do not tag an unrelated commit. No automatic updater is claimed.
