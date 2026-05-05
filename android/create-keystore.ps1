# PowerShell script to create Android release keystore
# Run this script from your project root directory

Write-Host "Creating Android release keystore..." -ForegroundColor Green
Write-Host ""

# Try to find keytool
$keytoolPath = $null

# Check if keytool is in PATH
try {
    $keytoolPath = (Get-Command keytool -ErrorAction Stop).Source
    Write-Host "Found keytool in PATH: $keytoolPath" -ForegroundColor Cyan
} catch {
    # Try Android Studio location
    $androidStudioKeytool = "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe"
    if (Test-Path $androidStudioKeytool) {
        $keytoolPath = $androidStudioKeytool
        Write-Host "Found keytool in Android Studio: $keytoolPath" -ForegroundColor Cyan
    } else {
        Write-Host "ERROR: keytool not found!" -ForegroundColor Red
        Write-Host "Please install Java JDK or Android Studio" -ForegroundColor Yellow
        exit 1
    }
}

# Check if android directory exists
if (-not (Test-Path "android")) {
    Write-Host "ERROR: android directory not found!" -ForegroundColor Red
    Write-Host "Please run this script from your Flutter project root directory" -ForegroundColor Yellow
    exit 1
}

# Check if keystore already exists
if (Test-Path "android/upload-keystore.jks") {
    Write-Host "WARNING: upload-keystore.jks already exists!" -ForegroundColor Yellow
    $overwrite = Read-Host "Do you want to overwrite it? (yes/no)"
    if ($overwrite -ne "yes") {
        Write-Host "Cancelled." -ForegroundColor Yellow
        exit 0
    }
}

Write-Host ""
Write-Host "You will be prompted to enter:" -ForegroundColor Yellow
Write-Host "  1. Keystore password (create a strong password)" -ForegroundColor Yellow
Write-Host "  2. Re-enter password" -ForegroundColor Yellow
Write-Host "  3. Your name/organization details" -ForegroundColor Yellow
Write-Host ""
Write-Host "IMPORTANT: Remember your password! You'll need it to sign your app." -ForegroundColor Red
Write-Host ""

# Run keytool command
& $keytoolPath -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS: Keystore created at android/upload-keystore.jks" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "  1. Update android/key.properties with your passwords" -ForegroundColor White
    Write-Host "  2. Test with: flutter build appbundle --release" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "ERROR: Failed to create keystore" -ForegroundColor Red
    exit 1
}

