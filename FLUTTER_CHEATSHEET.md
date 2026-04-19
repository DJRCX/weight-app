# 🚀 Flutter & Dart Command Cheatsheet

A comprehensive guide for local development, code quality, and Android-focused release workflows.

---

## 🛠️ Core Development Commands

### Project Initialization & Setup
| Command | Description |
| :--- | :--- |
| `flutter doctor` | Check environment health and missing dependencies |
| `flutter devices` | List all connected devices or active emulators |
| `flutter emulators` | List and launch available emulators |
| `flutter pub get` | Fetch and install package dependencies |
| `flutter pub upgrade` | Upgrade dependencies to newer versions |
| `flutter pub outdated` | Check for outdated dependencies |

### Running & Debugging
| Command | Description |
| :--- | :--- |
| `flutter run` | Run app on connected device (Debug mode) |
| `flutter run -d <device_id>`| Run on a specific device |
| `flutter run --release` | Run in release mode (maximum performance) |
| `flutter run --debug` | Run in debug mode (default) |
| `flutter clean` | Delete the `build/` folder and cache (solves 90% of issues) |

---

## ✨ Code Quality & Maintenance

### Formatting & Analysis
| Command | Description |
| :--- | :--- |
| `dart format .` | Auto-format all files in the current directory |
| `flutter analyze` | Run static analysis (finds lints and potential bugs) |
| `dart fix --apply` | Automatically apply fixes for lint issues |
| `dart fix --dry-run` | Preview which fixes would be applied |

### Testing
| Command | Description |
| :--- | :--- |
| `flutter test` | Run all unit and widget tests |
| `flutter test test/specific_test.dart` | Run a single test file |
| `flutter test --coverage` | Generate code coverage report |

---

## 🏗️ Code Generation (Build Runner)
Essential when using libraries like `riverpod_generator`, `freezed`, or `json_serializable`.

| Command | Description |
| :--- | :--- |
| `dart run build_runner build` | Run a one-time build to generate code |
| `dart run build_runner watch` | Continuously watch and rebuild on changes |
| `dart run build_runner build --delete-conflicting-outputs` | Force build and overwrite conflicts |

---

## 🤖 Android Specific Workflows

### Build & Release
| Command | Description |
| :--- | :--- |
| `flutter build apk` | Build a universal FAT APK |
| `flutter build apk --split-per-abi` | Build smaller, architecture-specific APKs |
| `flutter build appbundle` | Build an Android App Bundle (.aab) for Play Store |
| `flutter build apk --release --obfuscate --split-debug-info=./debug` | Build with obfuscation |

### Device Management
| Command | Description |
| :--- | :--- |
| `flutter install` | Install the built APK/app on a connected device |
| `flutter screenshot` | Capture a screenshot of the running app |
| `adb devices` | (ADB) List connected Android devices |
| `adb logcat` | (ADB) Stream detailed system logs |

---

## 🌐 CI/CD & Production

### Automated Checks
```bash
# Typical CI workflow sequence
flutter pub get
flutter format --set-exit-if-changed .
flutter analyze
flutter test
```

### Advanced Builds
```bash
# Build for Android with specific flavors (if configured)
flutter build apk --flavor production -t lib/main_production.dart

# Build with specific Dart defines (env variables)
flutter build apk --dart-define=API_KEY=your_secret_key
```

### Keytool (Signing)
```bash
# Generate a new upload keystore (Example)
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

---

> [!TIP]
> **Pro Tip:** Always run `flutter clean` followed by `flutter pub get` after pulling major changes from Git or switching branches to avoid stale build artifacts.
