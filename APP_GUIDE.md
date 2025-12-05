# 📱 App Structure & Flow

## 🎯 How It Works

```
User Takes/Selects Image(s)
         ↓
    main.dart (UI)
         ↓
food_classifier_service.dart
         ↓
    Render API
         ↓
  Prediction Results
         ↓
nutrition_service.dart
         ↓
results_screen.dart (Display)
```

---

## 📂 File Descriptions

### `/lib/main.dart`
**Purpose**: Main UI and entry point
**Features**:
- Camera button to take photos
- Gallery button to select multiple images
- Image preview grid
- "Classify Food" button
- Loading spinner during processing

### `/lib/config/api_config.dart`
**Purpose**: Centralized configuration
**What to Edit**: Your Render API URL
```dart
static const String apiUrl = 'https://your-api.onrender.com/predict';
```

### `/lib/models/prediction_result.dart`
**Purpose**: Data models for API responses
**Classes**:
- `PredictionResult`: Single prediction with food name & confidence
- `FoodPrediction`: Contains top prediction + top 3 predictions + image path

### `/lib/services/food_classifier_service.dart`
**Purpose**: Handles API communication
**Methods**:
- `classifyImage()`: Sends single image to API
- `classifyMultipleImages()`: Processes multiple images
**Supports**: Multiple API response formats

### `/lib/services/nutrition_service.dart`
**Purpose**: Provides nutrition data and health tips
**Contains**:
- Nutrition database for 15+ common foods
- `getNutritionInfo()`: Returns nutrition data for a food
- `getHealthSuggestions()`: Generates personalized health tips

### `/lib/screens/results_screen.dart`
**Purpose**: Beautiful results display
**Shows**:
- Food image
- Top prediction with confidence badge
- Top 3 predictions with rankings (🥇🥈🥉)
- Nutrition facts card
- Health suggestions

---

## 🔄 Data Flow Example

### 1. User Selects Pizza Image
```dart
User clicks Gallery → ImagePicker selects image → Stored in _selectedImages
```

### 2. User Clicks "Classify Food"
```dart
main.dart: _classifyImages() called
    ↓
food_classifier_service.dart: classifyImage(imagePath)
    ↓
HTTP POST to Render API with image
    ↓
API Response: {"class": "pizza", "confidence": 0.95}
    ↓
Parsed into PredictionResult object
    ↓
Wrapped in FoodPrediction with top 3 predictions
```

### 3. Display Results
```dart
Navigate to results_screen.dart
    ↓
For "pizza" → nutrition_service.getNutritionInfo("pizza")
    ↓
Returns: 285 cal, 12g protein, 36g carbs, etc.
    ↓
nutrition_service.getHealthSuggestions(nutritionInfo)
    ↓
Returns: ["⚠️ High calorie food", "💪 High protein", ...]
    ↓
Display everything in beautiful cards
```

---

## 🎨 UI Components

### Home Screen
```
┌─────────────────────────────┐
│   Food Classifier App       │ ← App Bar
├─────────────────────────────┤
│  🍽️ Welcome Card            │
│  Upload food images...      │
├─────────────────────────────┤
│  [📷 Camera] [🖼️ Gallery]   │ ← Action Buttons
├─────────────────────────────┤
│  Selected Images:           │
│  [img] [img] [img] ←→      │ ← Horizontal Scroll
├─────────────────────────────┤
│  [🍔 Classify Food]         │ ← Main Action
└─────────────────────────────┘
```

### Results Screen
```
┌─────────────────────────────┐
│ ← Food Classification       │
├─────────────────────────────┤
│  [Food Image Preview]       │
├─────────────────────────────┤
│  🍽️ Detected Food           │
│  ┌─────────────────────┐   │
│  │ PIZZA         95%  │   │ ← Top Prediction
│  └─────────────────────┘   │
├─────────────────────────────┤
│  📊 Top 3 Predictions       │
│  🥇 1. Pizza       95%     │
│  🥈 2. Pasta       3%      │
│  🥉 3. Burger      2%      │
├─────────────────────────────┤
│  🥗 Nutrition Analysis      │
│  🔥 Calories: 285 kcal     │
│  💪 Protein:  12g          │
│  🍞 Carbs:    36g          │
│  🧈 Fat:      10g          │
│  🌾 Fiber:    2.3g         │
├─────────────────────────────┤
│  💡 Health Suggestions      │
│  • High calorie food       │
│  • High protein content    │
│  • Consider portion control│
└─────────────────────────────┘
```

---

## 🔧 Customization Points

### Change App Name
**File**: `pubspec.yaml`
```yaml
name: your_app_name
```

### Change App Colors
**File**: `lib/main.dart`
```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // Change color
```

### Add More Nutrition Data
**File**: `lib/services/nutrition_service.dart`
```dart
'sushi': NutritionInfo(
  foodName: 'Sushi',
  calories: 150,
  // ... add values
),
```

### Modify API Field Name
**File**: `lib/services/food_classifier_service.dart`
```dart
var imageFile = await http.MultipartFile.fromPath(
  'image', // Change 'file' to 'image' if your API expects 'image'
  imagePath,
);
```

### Add Loading Messages
**File**: `lib/main.dart`
```dart
_statusMessage = 'Analyzing your delicious food...'; // Custom message
```

---

## 🧪 Testing Workflow

1. **Test API First**:
   ```bash
   dart test/api_test.dart
   ```

2. **Update API Config**:
   Edit `lib/config/api_config.dart`

3. **Run App**:
   ```bash
   flutter run
   ```

4. **Test Flow**:
   - Open app
   - Select test image
   - Click "Classify Food"
   - Verify results display correctly

---

## 📊 API Integration Details

### Request Format
```
POST /predict
Content-Type: multipart/form-data

file: [binary image data]
```

### Supported Response Formats

**Format A** (Simple):
```json
{
  "class": "pizza",
  "confidence": 0.95
}
```

**Format B** (Detailed):
```json
{
  "predictions": [
    {"class": "pizza", "confidence": 0.95},
    {"class": "pasta", "confidence": 0.03}
  ]
}
```

**Format C** (Alternative):
```json
[
  {"food_name": "pizza", "score": 0.95}
]
```

All formats are automatically detected and parsed! ✨

---

## 🐛 Debug Mode

To enable detailed logging, add to `food_classifier_service.dart`:

```dart
print('Sending to: $apiUrl');
print('Response: ${response.body}');
```

---

## 🚀 Performance Tips

1. **Image Size**: Consider resizing large images before upload
2. **Batch Processing**: App already handles multiple images efficiently
3. **Caching**: Results could be cached for repeated images
4. **Error Handling**: App includes comprehensive error messages

---

## 📱 Supported Platforms

| Platform | Camera | Gallery | Notes |
|----------|--------|---------|-------|
| Android  | ✅     | ✅      | Full support |
| iOS      | ✅     | ✅      | Full support |
| Web      | ⚠️     | ✅      | Camera limited |
| Windows  | ❌     | ✅      | Gallery only |
| macOS    | ❌     | ✅      | Gallery only |
| Linux    | ❌     | ✅      | Gallery only |

---

## 🎓 Learning Resources

- **Flutter Docs**: https://docs.flutter.dev
- **Image Picker**: https://pub.dev/packages/image_picker
- **HTTP Package**: https://pub.dev/packages/http
- **Material Design**: https://m3.material.io

---

**Need help? Check SETUP.md or README.md for detailed instructions!**
