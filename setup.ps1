
# Check for Flutter SDK
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Host "Flutter SDK not found. Please install it from https://flutter.dev"
    exit
}

# Check for Android SDK
if (-not $env:ANDROID_HOME) {
    Write-Host "ANDROID_HOME environment variable not set. Please install Android SDK and set the variable."
    exit
}

# Run flutter doctor
flutter doctor

# Get dependencies
flutter pub get
