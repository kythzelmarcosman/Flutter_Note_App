## Adaptive Theme Icons Setup Guide

This document explains how to set up adaptive launcher icons that change based on the device theme.

### What's Been Done:

✅ **Flutter Assets**
- Created `DynamicLogo` widget in `lib/widgets/dynamic_logo.dart`
- Added icon assets to `pubspec.yaml`
- Icons are referenced as:
  - Light: `assets/Lighticon.png`
  - Dark: `assets/Darkicon.png`

✅ **Android Configuration**
- Created adaptive icon configuration in `android/app/src/main/res/mipmap-anydpi-v33/ic_launcher.xml`
- Created colors configuration in `android/app/src/main/res/values/colors.xml`

### How to Use the Dynamic Logo in Your App:

You can use the `DynamicLogo` widget anywhere you want to display a theme-aware icon:

```dart
import 'package:notes/widgets/dynamic_logo.dart';

// In your AppBar or elsewhere:
DynamicLogo(size: 32)
```

The widget automatically:
- Detects the current theme (light/dark)
- Displays the appropriate icon
- Updates when theme changes

### Additional Setup for Complete Launcher Icon:

#### For Android:
1. The adaptive icon is configured, but ensure your PNG images are placed at:
   - `lib/assets/Lighticon.png`
   - `lib/assets/Darkicon.png`

#### For iOS:
You need to manually configure icons in XCode:
1. Open `ios/Runner.xcworkspace` in XCode
2. Go to Assets.xcassets
3. Add your light and dark icons
4. Configure the app icon set with both variants

### Displaying the Dynamic Logo in InfoScreen or Home:

```dart
// In your NotesPage or anywhere:
appBar: AppBar(
  leading: Padding(
    padding: EdgeInsets.all(8),
    child: DynamicLogo(size: 24),
  ),
),
```

### Resources:
- [Flutter Adaptive Icons Documentation](https://flutter.dev/to/adaptive-icons)
- [Android Adaptive Icons Guide](https://developer.android.com/guide/practices/ui_guidelines/icon_design_adaptive)
