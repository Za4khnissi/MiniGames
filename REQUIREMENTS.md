# Requirements

This document outlines the necessary dependencies and tools required to build and run the Modular Minigames application.

## Core Dependencies

### Flutter SDK

Flutter is required to build and run the application. If you do not have Flutter installed, follow the official installation guide for your operating system.

- **Windows**: [Install Flutter on Windows](https://docs.flutter.dev/get-started/install/windows)
- **macOS**: [Install Flutter on macOS](https://docs.flutter.dev/get-started/install/macos)
- **Linux**: [Install Flutter on Linux](https://docs.flutter.dev/get-started/install/linux)

After installation, verify that the `flutter` command is available in your terminal by running:
```sh
flutter --version
```

### Dart SDK
The Dart SDK is bundled with Flutter, so no separate installation is necessary.

## Android Development
### Android SDK
The Android SDK is required to build the application for Android devices. The easiest way to install the Android SDK is by installing Android Studio.

1. **Install Android Studio**:
   - Download and install Android Studio from the [official website](https://developer.android.com/studio).
   - During the setup wizard, make sure to install the following components:
     - Android SDK
     - Android SDK Command-line Tools
     - Android SDK Build-Tools

2. **Configure Android SDK Path**:
   - Once installed, you may need to configure the Android SDK path in your system's environment variables.
   - Set the `ANDROID_HOME` environment variable to the location of your Android SDK.

3. **Accept Android Licenses**:
   - Run the following command to ensure all Android licenses are accepted:
     ```sh
     flutter doctor --android-licenses
     ```
## iOS Development
### Xcode
To build the application for iOS devices, you will need a Mac with Xcode installed.

- **Install Xcode**:
  - Install Xcode from the [Mac App Store](https://apps.apple.com/us/app/xcode/id497799835?mt=12).
  - After installation, open Xcode to accept the license agreement.
## IDEs
You can use either Visual Studio Code or Android Studio for development.

### Visual Studio Code
- **Install VS Code**: [Download VS Code](https://code.visualstudio.com/)
- **Flutter Extension**: Install the [Flutter extension](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter) from the VS Code Marketplace.

### Android Studio
- **Flutter Plugin**: If you are using Android Studio, make sure to install the [Flutter plugin](https://plugins.jetbrains.com/plugin/9212-flutter) from the plugins marketplace.
