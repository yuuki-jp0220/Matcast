$ErrorActionPreference = 'Stop'

# Run from the Matcast repository root.
if (-not (Test-Path 'pubspec.yaml')) {
    throw 'pubspec.yaml was not found. Run this script from the Matcast repository root.'
}

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw 'Flutter SDK was not found in PATH. Install Flutter and reopen PowerShell.'
}

Write-Host 'Generating the Android platform files for the existing Flutter project...'
flutter create --platforms=android --org jp.yuuki.matcast .
if ($LASTEXITCODE -ne 0) { throw 'flutter create failed.' }

Write-Host 'Resolving Flutter dependencies...'
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed.' }

Write-Host 'Building a debug APK...'
flutter build apk --debug
if ($LASTEXITCODE -ne 0) { throw 'Android debug APK build failed.' }

Write-Host ''
Write-Host 'Build complete: build\app\outputs\flutter-apk\app-debug.apk'
