param([Parameter(Mandatory=$true)][string]$Destination)
$ErrorActionPreference='Stop'
$Destination=(Resolve-Path $Destination).Path
$csc=Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if(!(Test-Path $csc)){throw 'C# compiler (.NET Framework 4.x) not found.'}
$out=Join-Path $Destination 'Vodka-Launcher.exe'
& $csc /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/out:$out" "/win32icon:$PSScriptRoot\Vodka.ico" /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Management.dll /reference:System.Web.Extensions.dll "$PSScriptRoot\Launcher.cs"
if($LASTEXITCODE -ne 0 -or !(Test-Path $out)){throw 'Launcher build failed.'}
Write-Host "Launcher: $out"
