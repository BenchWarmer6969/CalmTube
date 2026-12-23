param(
    [string]$SmartTubeDir = "C:\Users\msabh\.gemini\antigravity\scratch\SmartTube",
    [string]$PatchPath = "$PSScriptRoot\youtube-tv-ui.patch",
    [ValidateSet("stbeta", "ststable")]
    [string]$Flavor = "stbeta",
    [ValidateSet("Debug", "Release")]
    [string]$BuildType = "Debug",
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $PatchPath)) {
    throw "Patch file not found: $PatchPath"
}

if (-not (Test-Path "$SmartTubeDir\.git")) {
    Write-Host "Cloning upstream SmartTube with submodules..."
    git clone --recurse-submodules https://github.com/yuliskov/SmartTube.git $SmartTubeDir
} else {
    Write-Host "Resetting repo to clean upstream SmartTube..."
    git -C $SmartTubeDir reset --hard HEAD
    git -C $SmartTubeDir clean -fd
    git -C $SmartTubeDir fetch origin
    git -C $SmartTubeDir pull --ff-only origin master
    git -C $SmartTubeDir submodule update --init --recursive
}

Write-Host "Checking UI-only patch..."
git -C $SmartTubeDir apply --check $PatchPath
if ($LASTEXITCODE -ne 0) {
    throw "Patch does not apply cleanly to this upstream version. Check conflicts before building."
}

Write-Host "Applying YouTube TV UI patch..."
git -C $SmartTubeDir apply $PatchPath

if ($SkipBuild) {
    Write-Host "Done! UI-only patch applied cleanly (build skipped)."
    exit 0
}

$capFlavor = $Flavor.Substring(0,1).ToUpper() + $Flavor.Substring(1)
$task = "assemble${capFlavor}${BuildType}"
Write-Host "Building $task ..."
Push-Location $SmartTubeDir
try {
    .\gradlew.bat $task
} finally {
    Pop-Location
}
