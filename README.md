# Flutter Labs Work

## Project Overview

Flutter Labs Work is a cross-platform Flutter UI exercise created for a university Mobile Application Development course. The app demonstrates Material 3 cards and circular avatars, including an app-bar avatar, local and network images, compact and medium cards, and a responsive full-width dashboard card.

## Key Features

- Circular avatar loaded from a bundled asset
- Circular avatar loaded from a network image
- Local asset avatar reused in the app bar
- Compact, medium, and large cards with distinct Material 3 color schemes
- Icon labels for quick actions and dashboard categories
- Responsive layout with scrolling and wrapping content
- Web, Android, iOS, Linux, macOS, and Windows platform scaffolding

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **UI:** Material 3, Material Icons
- **Main dependency:** `audioplayers` 6.8.1
- **Icon package:** `cupertino_icons` 1.0.9
- **Development/linting:** `flutter_test`, `flutter_lints` 6.0.0
- **Android:** Kotlin 2.4.0, Android Gradle Plugin 9.1.0, Gradle 9.3.1, Java 17
- **Platforms:** Swift/Xcode for iOS and macOS, CMake/C++ for Linux and Windows

The `audioplayers` package is listed in `pubspec.yaml`, but it is not currently used by the application source.

## Prerequisites

- Flutter SDK 3.44.0 or newer
- Dart SDK 3.13.3 or newer (the package is constrained to Dart `>=3.13.3 <4.0.0`)
- Git
- An available Flutter target:
  - Android device/emulator plus Android SDK and JDK 17
  - Chrome or another configured browser for web
  - macOS and Xcode for iOS or macOS builds
  - Linux desktop dependencies for Linux builds
  - Visual Studio with C++ tooling for Windows builds

## Installation and Setup

```bash
# Clone the repository
git clone https://github.com/Rival5555/flutter-labs-work.git
cd flutter-labs-work

# Download Flutter and Dart dependencies
flutter pub get

# Confirm that Flutter sees the required tools and a usable device
flutter doctor
flutter devices
```

Run the app on a selected device:

```bash
flutter run
```

To select a device explicitly:

```bash
flutter run -d <device-id>
```

The network avatar is loaded from `https://picsum.photos/id/1005/300/300`, so the app needs network access to display that avatar.

## Environment Variables

No environment variables or `.env` files are required by the current source code.

## Usage

### Run the app

```bash
flutter run
```

For web development:

```bash
flutter run -d chrome
```

### Analyze and test

```bash
flutter analyze
flutter test
```

The widget test verifies that the app bar title, three `CircleAvatar` widgets, both avatar labels, and all three card headings render.

### Build

```bash
# Android APK
flutter build apk

# Web
flutter build web

# macOS (run on macOS)
flutter build macos

# iOS (run on macOS)
flutter build ios

# Windows (run on Windows)
flutter build windows

# Linux (run on Linux)
flutter build linux
```

## Project Structure

```text
.
├── lib/
│   └── main.dart                 # App entry point and all current UI widgets
├── test/
│   └── widget_test.dart          # Widget test for the cards and avatars
├── assets/
│   ├── images/logo.png           # Local avatar and app-bar image
│   └── note1.wav through note7.wav
├── android/                      # Android Gradle project
├── ios/                          # iOS Xcode project
├── web/                          # Web entry point and PWA manifest
├── linux/                        # Linux desktop runner
├── macos/                        # macOS desktop runner
├── windows/                      # Windows desktop runner
├── pubspec.yaml                  # Package metadata and dependencies
├── pubspec.lock                  # Resolved dependency versions
└── analysis_options.yaml         # Flutter lint configuration
```

## Contributing

This repository does not currently include a `CONTRIBUTING.md` file or a documented contribution workflow. To contribute:

1. Fork the repository.
2. Create a focused feature or fix branch.
3. Make and format your changes.
4. Run `flutter analyze` and `flutter test`.
5. Open a pull request describing the behavior changed and how to verify it.

## License

No license file or SPDX license declaration is currently present in this repository. Rights to the source are therefore not explicitly granted; consult the repository owner before reuse or redistribution.
