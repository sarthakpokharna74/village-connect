# Automated Windows Build & Installer Script for GramConnect
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host " Building GramConnect Windows Release App... " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

flutter build windows --release
if ($LASTEXITCODE -ne 0) {
    Write-Host "Flutter build failed!" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "`n=============================================" -ForegroundColor Cyan
Write-Host " Compiling Inno Setup Windows Installer...   " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

$isccPath = "C:\Users\spokh\AppData\Local\Programs\Inno Setup 7\ISCC.exe"
if (-not (Test-Path $isccPath)) {
    $isccPath = (Get-Command ISCC.exe -ErrorAction SilentlyContinue).Source
}

if (-not (Test-Path $isccPath)) {
    Write-Host "ISCC.exe not found! Please check Inno Setup installation." -ForegroundColor Red
    exit 1
}

& "$isccPath" "windows\installer\inno_setup.iss"
if ($LASTEXITCODE -ne 0) {
    Write-Host "Inno Setup compilation failed!" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "`n=============================================" -ForegroundColor Green
Write-Host " SUCCESS! Installer ready at:" -ForegroundColor Green
Write-Host " build\windows\installer\GramConnect_Setup.exe" -ForegroundColor Yellow
Write-Host "=============================================" -ForegroundColor Green

