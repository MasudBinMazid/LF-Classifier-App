# App Icon and Splash Screen Setup Instructions

## Step 1: Save the Icon Image
1. Save your green apple food icon image as `icon.png`
2. Place it in: `g:\Food\local_food_classifier\assets\icon.png`
3. **Recommended size:** 1024x1024 pixels (PNG format with transparent background works best)

## Step 2: Install Dependencies
Open terminal in the project folder and run:
```powershell
flutter pub get
```

## Step 3: Generate App Icons
Run this command to generate all app icon sizes for Android and iOS:
```powershell
flutter pub run flutter_launcher_icons
```

This will automatically create:
- Android icons (mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi)
- iOS icons (all required sizes)
- Adaptive icons for Android

## Step 4: Generate Splash Screen
Run this command to generate splash screens:
```powershell
flutter pub run flutter_native_splash:create
```

This will create:
- Android splash screen (including Android 12+)
- iOS splash screen
- White background with centered icon

## Step 5: Rebuild and Test
After generating icons and splash screen, rebuild the app:
```powershell
flutter clean
flutter pub get
flutter run -d R58R51SMQAV
```

## Configuration Details

### Icon Settings (pubspec.yaml)
- **Android:** Adaptive icons with white background
- **iOS:** Standard app icons
- **Source:** `assets/icon.png`

### Splash Screen Settings (pubspec.yaml)
- **Background Color:** White (#FFFFFF)
- **Image:** Your green apple icon (centered)
- **Platforms:** Android (including Android 12+) and iOS

## Troubleshooting

### If icons don't appear:
1. Make sure `icon.png` is in the correct folder
2. Run `flutter clean` and `flutter pub get`
3. Uninstall the app from your device
4. Rebuild and reinstall

### If splash screen doesn't show:
1. Run `flutter pub run flutter_native_splash:create` again
2. Clean and rebuild the project
3. Uninstall and reinstall the app

## File Locations After Generation

### Android Icons:
- `android/app/src/main/res/mipmap-*/ic_launcher.png`
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`

### iOS Icons:
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

### Splash Screens:
- `android/app/src/main/res/drawable*/launch_background.xml`
- `ios/Runner/Assets.xcassets/LaunchImage.imageset/`

---

**Note:** The icon image you provided (green apple with fork and spoon) is perfect for a food classification app! Make sure to save it at high resolution (1024x1024px) for best results across all devices.
