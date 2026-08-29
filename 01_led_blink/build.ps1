# Pico W Build and Upload Script
# Usage: .\build.ps1
#
# What this does:
# 1. Builds your code (cmake + ninja)
# 2. Tries to upload automatically over USB using picotool
# 3. If automatic upload fails, opens the folder so you can drag the .uf2

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pico W Build and Upload Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Run from the folder where this script lives
Set-Location -Path $PSScriptRoot

# --- STEP 1: BUILD ---

if (-Not (Test-Path "build")) {
    Write-Host "[1/4] Creating build folder..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path "build" | Out-Null
} else {
    Write-Host "[1/4] Build folder exists." -ForegroundColor Green
}

Set-Location -Path "build"

if (-Not (Test-Path "build.ninja")) {
    Write-Host "[2/4] Running CMake (first build)..." -ForegroundColor Yellow
    cmake -DPICO_BOARD=pico_w -G "Ninja" ..
    if ($LASTEXITCODE -ne 0) {
        Write-Host "CMake failed! Check your CMakeLists.txt" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
} else {
    Write-Host "[2/4] CMake already configured." -ForegroundColor Green
}

Write-Host "[3/4] Building..." -ForegroundColor Yellow
ninja
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed! Check your code for errors." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Find the .uf2 file
$uf2File = Get-ChildItem -Path "." -Filter "*.uf2" -File | Select-Object -First 1

if (-Not $uf2File) {
    Write-Host "Build succeeded but no .uf2 found." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Build successful: $($uf2File.Name)" -ForegroundColor Green

# --- STEP 2: UPLOAD ---

# Find picotool
$picotool = "C:\Users\BHUVAN\.pico-sdk\picotool\2.3.0\picotool\picotool.exe"

if (-Not (Test-Path $picotool)) {
    # Try to find it in PATH
    $picotoolCmd = Get-Command picotool -ErrorAction SilentlyContinue
    if ($picotoolCmd) {
        $picotool = $picotoolCmd.Source
    }
}

if (Test-Path $picotool) {
    Write-Host ""
    Write-Host "[4/4] Uploading to Pico W..." -ForegroundColor Yellow
    
    # First, try to reboot the Pico into BOOTSEL mode (if it's running code)
    Write-Host "  Trying to reboot Pico into BOOTSEL mode..." -ForegroundColor Gray
    & $picotool reboot -u -f 2>$null
    
    # Wait for it to enter BOOTSEL mode
    Start-Sleep -Seconds 2
    
    # Now load the .uf2 file
    Write-Host "  Loading firmware..." -ForegroundColor Gray
    & $picotool load $uf2File.FullName -f
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  UPLOAD SUCCESSFUL!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  Your code is now running on the Pico W!" -ForegroundColor White
        Write-Host ""
        Read-Host "Press Enter to close"
        exit 0
    } else {
        Write-Host "Automatic upload failed." -ForegroundColor Yellow
        Write-Host "Falling back to manual drag-and-drop." -ForegroundColor Yellow
    }
} else {
    Write-Host "picotool not found, using manual drag-and-drop." -ForegroundColor Yellow
}

# --- FALLBACK: Manual drag and drop ---

Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "  MANUAL UPLOAD REQUIRED" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Your firmware file:" -ForegroundColor White
Write-Host "  $($uf2File.FullName)" -ForegroundColor Cyan
Write-Host ""
Write-Host "Steps:" -ForegroundColor Yellow
Write-Host "  1. Unplug Pico W" -ForegroundColor White
Write-Host "  2. Hold BOOTSEL, plug in, release after 3 sec" -ForegroundColor White
Write-Host "  3. Drag the .uf2 file onto RPI-RP2 drive" -ForegroundColor White
Write-Host "  4. Done!" -ForegroundColor White
Write-Host ""

# Open the folder with the .uf2 file
Set-Location -Path $PSScriptRoot
Invoke-Item "$PSScriptRoot\build"

Read-Host "Press Enter to close"
