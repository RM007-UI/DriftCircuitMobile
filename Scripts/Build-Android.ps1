[CmdletBinding()]
param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '..\RaveDriftMobile'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\BuildOutput')
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($env:UE_ROOT)) {
    throw 'UE_ROOT is not set. Set it to the Unreal Engine installation root, for example D:\Epic Games\UE_5.4.'
}

$RunUAT = Join-Path $env:UE_ROOT 'Engine\Build\BatchFiles\RunUAT.bat'
$ProjectFile = Join-Path $ProjectRoot 'RaveDriftMobile.uproject'

if (-not (Test-Path -LiteralPath $RunUAT)) { throw "RunUAT.bat was not found at: $RunUAT" }
if (-not (Test-Path -LiteralPath $ProjectFile)) { throw "Unreal project file was not found at: $ProjectFile" }

$OutputDirectory = [System.IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null

$Arguments = @(
    'BuildCookRun', "-project=$ProjectFile", '-noP4', '-platform=Android',
    '-clientconfig=Shipping', '-build', '-cook', '-stage', '-pak', '-package',
    '-archive', "-archivedirectory=$OutputDirectory", '-unattended', '-utf8output'
)

Write-Host "Building Android package with Unreal Engine at: $env:UE_ROOT"
& $RunUAT @Arguments
if ($LASTEXITCODE -ne 0) { throw "Unreal Automation Tool failed with exit code $LASTEXITCODE" }

$Apks = @(Get-ChildItem -Path $OutputDirectory -Recurse -Filter '*.apk' -File)
if ($Apks.Count -eq 0) { throw "Build completed but no APK was found under: $OutputDirectory" }
Write-Host 'APK output(s):'
$Apks | ForEach-Object { Write-Host $_.FullName }
