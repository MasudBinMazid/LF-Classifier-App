# ⚠️ Important Web Platform Limitations

## Current Status
The Food Classifier app works fully on **Android** and **iOS** platforms. However, there are significant limitations on **Web** platform:

### Web Platform Issues

1. **API Calls Don't Work on Web**
   - The `http` package's `MultipartFile` is not supported on Flutter Web
   - File upload to your Render API will fail on web
   - Error: "MultipartFile is only supported where dart:io is available"

2. **Image Preview Works**
   - Images selected from gallery can be previewed on web
   - But cannot be sent to the API for classification

### ✅ Recommended Platforms

**Use these platforms for full functionality:**
- ✅ **Android** - Fully supported (camera + gallery + API)
- ✅ **iOS** - Fully supported (camera + gallery + API)
- ✅ **Windows** - Gallery + API supported
- ✅ **macOS** - Gallery + API supported
- ✅ **Linux** - Gallery + API supported

**Limited functionality:**
- ⚠️ **Web** - Gallery preview only (no API calls, no camera)

### How to Run on Mobile/Desktop

#### Android
```bash
flutter run -d android
```

#### iOS (Mac only)
```bash
flutter run -d ios
```

#### Windows
```bash
flutter run -d windows
```

#### macOS
```bash
flutter run -d macos
```

### Web Workaround (Advanced)

If you need web support, you would need to:

1. **Use `dio` package instead of `http`** with `FormData`
2. **Or use `XMLHttpRequest` directly** with dart:html
3. **Update API service** to detect platform and use appropriate method

Example with dio:
```dart
// Add to pubspec.yaml
dependencies:
  dio: ^5.4.0

// Update food_classifier_service.dart
import 'package:dio/dio.dart';

Future<FoodPrediction> classifyImage(String imagePath) async {
  final dio = Dio();
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(imagePath),
  });
  
  final response = await dio.post(apiUrl, data: formData);
  // ... rest of code
}
```

### Current Recommendation

**For the best experience, please run the app on Android or iOS devices/emulators.**

To test on Android emulator:
```bash
# List available devices
flutter devices

# Run on Android
flutter run -d emulator-5554  # or your device id
```

---

## Why Web Has Limitations?

Flutter Web compiles to JavaScript and runs in browsers. Browsers have security restrictions:
- No direct file system access (no `dart:io`)
- Different network APIs
- Camera access is more restricted
- File uploads work differently than native platforms

For production web apps, you'd need to use web-specific packages and APIs.

---

## Summary

**Development:** Use Android/iOS emulator or physical device  
**Production:** Deploy as mobile app (Android/iOS) or desktop app (Windows/Mac/Linux)  
**Web:** Not recommended without significant modifications
