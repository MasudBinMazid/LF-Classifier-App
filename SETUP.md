# Quick Setup Guide

## ⚡ Quick Start (3 Steps)

### Step 1: Configure Your API
Open `lib/config/api_config.dart` and replace:
```dart
static const String apiUrl = 'YOUR_RENDER_API_URL_HERE';
```
with your actual Render API URL, for example:
```dart
static const String apiUrl = 'https://your-food-model.onrender.com/predict';
```

### Step 2: Install Dependencies (Already Done ✅)
```bash
flutter pub get
```

### Step 3: Run the App
```bash
flutter run
```

---

## 🔍 Testing Your API First

Before running the app, test your Render API to ensure it's working:

### Using PowerShell (Windows)
```powershell
$response = Invoke-WebRequest -Uri "https://your-model.onrender.com/predict" -Method POST -Form @{file = Get-Item "path\to\food_image.jpg"}
$response.Content
```

### Using curl (Mac/Linux)
```bash
curl -X POST -F "file=@/path/to/food_image.jpg" https://your-model.onrender.com/predict
```

### Using Postman
1. Create a new POST request
2. URL: `https://your-model.onrender.com/predict`
3. Body: form-data
4. Key: `file` (type: File)
5. Value: Select a food image
6. Send

---

## 📱 Running on Different Platforms

### Android
```bash
flutter run -d android
```

### iOS (Mac only)
```bash
flutter run -d ios
```

### Chrome (Web)
```bash
flutter run -d chrome
```

### Windows
```bash
flutter run -d windows
```

---

## 🐛 Common Issues & Solutions

### Issue: "No API URL configured"
**Solution**: Update `lib/config/api_config.dart` with your Render API URL

### Issue: "Camera permission denied"
**Solution**: 
- Android: Go to Settings > Apps > Food Classifier > Permissions > Enable Camera
- iOS: Go to Settings > Food Classifier > Enable Camera and Photos

### Issue: "Connection timeout"
**Solution**: 
- Check your internet connection
- Verify your Render API is running and not sleeping
- Increase timeout in `lib/config/api_config.dart`

### Issue: "Build failed"
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

---

## 🎯 API Response Examples

Your API should return one of these formats:

### Simple format:
```json
{
  "class": "pizza",
  "confidence": 0.95
}
```

### Detailed format:
```json
{
  "predictions": [
    {"class": "pizza", "confidence": 0.95},
    {"class": "burger", "confidence": 0.03},
    {"class": "pasta", "confidence": 0.02}
  ]
}
```

The app automatically handles both formats!

---

## ✅ Checklist Before First Run

- [ ] Updated API URL in `lib/config/api_config.dart`
- [ ] Tested API endpoint is working
- [ ] Run `flutter pub get` successfully
- [ ] Connected device or emulator is running
- [ ] Camera/Gallery permissions are understood

---

## 🚀 You're Ready!

Run: `flutter run`

The app will:
1. Open on your device/emulator
2. Allow you to take or select food images
3. Send them to your API for classification
4. Display results with nutrition info

Enjoy your Food Classifier App! 🍽️
