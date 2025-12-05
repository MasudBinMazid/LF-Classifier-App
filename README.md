# 🍽️ Food Classifier App

A Flutter mobile application that uses deep learning to classify food images and provide nutritional analysis.

## 📱 Features

- **Image Input**: Take photos with camera or select from gallery
- **Multiple Images**: Process single or multiple food images at once
- **AI Classification**: Detect food items using your deployed model via Render API
- **Confidence Levels**: Shows top prediction with confidence percentage
- **Top 3 Predictions**: Displays the top 3 most likely food classifications
- **Nutrition Analysis**: Provides detailed nutritional information per 100g serving:
  - Calories
  - Protein
  - Carbohydrates
  - Fat
  - Fiber
- **Health Suggestions**: AI-generated health tips based on nutritional content

## 🚀 Setup Instructions

### Prerequisites

- Flutter SDK (3.10.3 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- A deployed deep learning model on Render

### Installation Steps

1. **Clone or navigate to the project directory**
   ```bash
   cd g:\Food\local_food_classifier
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure your API endpoint**
   
   Open `lib/config/api_config.dart` and update the API URL:
   ```dart
   static const String apiUrl = 'https://your-model.onrender.com/predict';
   ```

4. **Configure Android permissions** (Already set up)
   
   The app needs camera and storage permissions. These are configured in:
   - `android/app/src/main/AndroidManifest.xml`

5. **Configure iOS permissions** (If targeting iOS)
   
   Update `ios/Runner/Info.plist`:
   ```xml
   <key>NSCameraUsageDescription</key>
   <string>This app needs camera access to take photos of food</string>
   <key>NSPhotoLibraryUsageDescription</key>
   <string>This app needs photo library access to select food images</string>
   ```

6. **Run the app**
   ```bash
   flutter run
   ```

## 📋 API Requirements

Your Render API should accept:
- **Method**: POST
- **Content-Type**: multipart/form-data
- **File field name**: `file`
- **Response format**: JSON

### Expected API Response Formats (Supported)

The app supports multiple response formats:

**Format 1: Single prediction**
```json
{
  "class": "pizza",
  "confidence": 0.95
}
```

**Format 2: Array of predictions**
```json
{
  "predictions": [
    {"class": "pizza", "confidence": 0.95},
    {"class": "pasta", "confidence": 0.03},
    {"class": "burger", "confidence": 0.02}
  ]
}
```

**Format 3: Direct array**
```json
[
  {"food_name": "pizza", "score": 0.95},
  {"food_name": "pasta", "score": 0.03},
  {"food_name": "burger", "score": 0.02}
]
```

## 📁 Project Structure

```
lib/
├── config/
│   └── api_config.dart          # API configuration
├── models/
│   └── prediction_result.dart   # Data models for predictions
├── screens/
│   └── results_screen.dart      # Results display screen
├── services/
│   ├── food_classifier_service.dart  # API communication
│   └── nutrition_service.dart        # Nutrition database
└── main.dart                    # Main app entry point
```

## 🍎 Supported Foods (Nutrition Database)

The app includes nutritional information for:
- Pizza, Burger, Sandwich
- Salad, Pasta, Rice, Noodles
- Chicken, Fish, Egg
- Bread, Soup
- Cake, Ice Cream
- Apple, Banana
- And more...

**Note**: If a food item is not in the database, generic nutritional values will be provided.

## 🎨 Customization

### Adding More Foods to Nutrition Database

Edit `lib/services/nutrition_service.dart` and add entries to the `_nutritionDatabase` map:

```dart
'your_food': NutritionInfo(
  foodName: 'Your Food',
  calories: 200,
  protein: 10.0,
  carbs: 30.0,
  fat: 5.0,
  fiber: 3.0,
  servingSize: '100g',
),
```

### Customizing the UI

- **Colors**: Update theme in `lib/main.dart`
- **Layout**: Modify `lib/screens/results_screen.dart`

## 🔧 Troubleshooting

### Common Issues

1. **API Connection Failed**
   - Verify your Render API URL is correct in `lib/config/api_config.dart`
   - Check that your API is deployed and running
   - Test your API with Postman or curl first

2. **Image Picker Not Working**
   - Ensure permissions are granted in device settings
   - Check AndroidManifest.xml / Info.plist for proper permission declarations

3. **Build Errors**
   - Run `flutter clean` then `flutter pub get`
   - Update Flutter: `flutter upgrade`

### Testing API Endpoint

Test your API with curl:
```bash
curl -X POST -F "file=@/path/to/food_image.jpg" https://your-model.onrender.com/predict
```

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web (with camera support limitations)
- ✅ Windows/Mac/Linux (gallery only)

## 🔐 Security Notes

- Never commit API keys to version control
- Use environment variables for sensitive data in production
- Consider adding API authentication for production deployments

## 📝 License

This project is open source and available for educational purposes.

## 🤝 Contributing

Feel free to fork, modify, and enhance this application!

## 📧 Support

For issues or questions, please refer to the Flutter documentation:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Image Picker Plugin](https://pub.dev/packages/image_picker)
- [HTTP Package](https://pub.dev/packages/http)

---

**Made with ❤️ using Flutter**
