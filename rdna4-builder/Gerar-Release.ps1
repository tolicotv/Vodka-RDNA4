param([string]$Source='C:\Games\Vodka-RDNA',[string]$Destination='C:\Games\Vodka-RDNA4-Release',[ValidateSet('x86-64','x86-64-v3','znver3')][string]$Cpu='x86-64')
$ErrorActionPreference='Stop'
$Source=(Resolve-Path $Source).Path
$Destination=[IO.Path]::GetFullPath($Destination)
if ($Destination.StartsWith($Source.TrimEnd('\')+'\',[StringComparison]::OrdinalIgnoreCase) -or $Destination -eq $Source -or (Test-Path $Destination)) { throw 'Escolha um destino novo, fora do repositorio.' }
Set-Location $Source
$f=Join-Path $Source 'crates\larp-gpu\src\pipeline\make.rs'
$t=[IO.File]::ReadAllText($f)
$old='(steady, while_held) = (steady.min(8), while_held.min(8));'
$new='(steady, while_held) = (steady.min(2), while_held.min(2));'
if($t.Contains($new)){Copy-Item $f "$f.release-backup"; [IO.File]::WriteAllText($f,$t.Replace($new,$old))}
if(!([IO.File]::ReadAllText($f)).Contains($old)){throw 'Limite original nao localizado.'}
$f=Join-Path $Source 'crates\larp-gpu\src\pipeline\host.rs'
$t=[IO.File]::ReadAllText($f)
$n=$t.Replace('tracing::info!(?shaders, "RDNA pipeline: creating");','tracing::trace!(?shaders, "host pipeline: creating");').Replace('tracing::info!(?shaders, "RDNA pipeline: made");','tracing::trace!(?shaders, "host pipeline: made");')
if($n -ne $t){Copy-Item $f "$f.release-backup"; [IO.File]::WriteAllText($f,$n)}
Remove-Item Env:LARP_PIPELINE_WORKERS,Env:LARP_IN_WORLD_PIPELINE_WORKERS -ErrorAction SilentlyContinue
$env:RUSTFLAGS="-C target-cpu=$Cpu"
$env:CARGO_TARGET_DIR=Join-Path $Source 'target'
$env:CARGO_PROFILE_RELEASE_OPT_LEVEL='3'
$env:CARGO_PROFILE_RELEASE_LTO='fat'
$env:CARGO_PROFILE_RELEASE_CODEGEN_UNITS='1'
cargo build --release --locked -p larp --target x86_64-pc-windows-msvc -j 6
if($LASTEXITCODE -ne 0){throw 'Build falhou.'}
New-Item -ItemType Directory $Destination | Out-Null
New-Item -ItemType Directory (Join-Path $Destination 'scripts') | Out-Null
Copy-Item (Join-Path $env:CARGO_TARGET_DIR 'x86_64-pc-windows-msvc\release\vodka.exe') $Destination
Copy-Item 'scripts\play.ps1','README.md','CHANGELOG.md','LICENSE' $Destination
Copy-Item 'scripts\get-runtimes.ps1','scripts\shader-pack.sha256' (Join-Path $Destination 'scripts')
foreach($d in @('D3D12','fsr','shader-replace','licenses','SDL3.dll')){if(Test-Path $d){Copy-Item $d $Destination -Recurse}}
& (Join-Path $Destination 'scripts\get-runtimes.ps1') -Destination $Destination -Components Shaders,D3D12,FSR,SDL3
& (Join-Path $PSScriptRoot 'Compilar-Launcher.ps1') -Destination $Destination
$licenses=Join-Path $Destination 'licenses'; New-Item -ItemType Directory $licenses -Force | Out-Null
Copy-Item 'crates\larp-gpu\d3d12ma\LICENSE.txt' (Join-Path $licenses 'D3D12MA-LICENSE.txt')
Copy-Item 'crates\larp-gpu\d3d12ma\NOTICES.txt' (Join-Path $licenses 'D3D12MA-NOTICES.txt')
Copy-Item 'crates\larp-ultrawide\CREDITS.txt' (Join-Path $licenses 'VI-Ultrawide-CREDITS.txt')
foreach($f in @('created-pipelines.bin','quad-pipelines.txt')){if(Test-Path "pipelines-list\$f"){New-Item -ItemType Directory (Join-Path $Destination 'pipelines-list') -Force | Out-Null; Copy-Item "pipelines-list\$f" (Join-Path $Destination 'pipelines-list')}}
Get-FileHash (Join-Path $Destination 'vodka.exe') | Out-File (Join-Path $Destination 'build-hash.txt')
Write-Host "Release pronta: $Destination"
Invoke-Item $Destination
