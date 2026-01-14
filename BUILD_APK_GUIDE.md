# 📦 How to Build APK

## Quick Build (Debug APK)

For testing on your device:

```bash
flutter build apk --debug
```

The APK will be located at:
```
build/app/outputs/flutter-apk/app-debug.apk
```

## Release Build (Optimized APK)

For distribution:

```bash
flutter build apk --release
```

The APK will be located at:
```
build/app/outputs/flutter-apk/app-release.apk
```

## Split APKs by Architecture (Smaller Size)

Build separate APKs for different CPU architectures:

```bash
flutter build apk --split-per-abi
```

This creates 3 APKs in `build/app/outputs/flutter-apk/`:
- `app-armeabi-v7a-release.apk` (32-bit ARM)
- `app-arm64-v8a-release.apk` (64-bit ARM - most modern phones)
- `app-x86_64-release.apk` (64-bit x86 - emulators)

**Recommended:** Use `app-arm64-v8a-release.apk` for most modern Android devices.

## Build App Bundle (For Google Play Store)

If you want to publish on Play Store:

```bash
flutter build appbundle --release
```

The bundle will be at:
```
build/app/outputs/bundle/release/app-release.aab
```

## Step-by-Step Process

### 1. Clean Previous Builds
```bash
flutter clean
```

### 2. Get Dependencies
```bash
flutter pub get
```

### 3. Generate Hive Adapters (if not done)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Build APK
```bash
flutter build apk --release
```

### 5. Find Your APK
Navigate to:
```
build/app/outputs/flutter-apk/app-release.apk
```

## Install APK on Device

### Via USB (ADB)
```bash
flutter install
```

Or manually:
```bash
adb install build/app/outputs/flutter-apk/app-release.apk
```

### Via File Transfer
1. Copy the APK to your phone
2. Open the APK file on your phone
3. Allow installation from unknown sources if prompted
4. Install the app

## APK Sizes (Approximate)

- **Debug APK**: ~50-60 MB (includes debugging tools)
- **Release APK**: ~20-25 MB (optimized)
- **Split APK (arm64)**: ~15-18 MB (smallest, recommended)

## Troubleshooting

### Build Failed?

1. **Clean and rebuild:**
   ```bash
   flutter clean
   flutter pub get
   flutter pub run build_runner build --delete-conflicting-outputs
   flutter build apk --release
   ```

2. **Check Flutter doctor:**
   ```bash
   flutter doctor
   ```

3. **Update Flutter:**
   ```bash
   flutter upgrade
   ```

### Signing Issues?

For release builds, you might need to sign the APK. For now, the debug signing is used automatically.

To create a proper signed release:
1. Create a keystore
2. Configure `android/key.properties`
3. Update `android/app/build.gradle.kts`

(This is only needed for Play Store distribution)

## Quick Commands Reference

```bash
# Debug APK (for testing)
flutter build apk --debug

# Release APK (optimized)
flutter build apk --release

# Split APKs (smaller size)
flutter build apk --split-per-abi

# App Bundle (for Play Store)
flutter build appbundle --release

# Install on connected device
flutter install

# Check build
flutter doctor
```

## What to Share

For testing with others, share:
- **Debug**: `app-debug.apk` (quick testing)
- **Release**: `app-arm64-v8a-release.apk` (best for modern phones)

## Notes

- Debug APKs are larger but easier to test
- Release APKs are optimized and smaller
- Split APKs are smallest but device-specific
- App Bundles are for Play Store only
- The app will request notification permissions on first launch
- Make sure to test on a real device for notifications

Enjoy your MedDose app! 💊
