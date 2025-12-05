# 🏗️ Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                         USER INTERFACE                          │
│                         (lib/main.dart)                         │
│  ┌──────────┐  ┌──────────┐  ┌────────────────────────────┐  │
│  │  Camera  │  │ Gallery  │  │  Selected Images Display    │  │
│  │  Button  │  │  Button  │  │  (Horizontal Scroll)        │  │
│  └────┬─────┘  └────┬─────┘  └────────────┬───────────────┘  │
│       │             │                       │                   │
│       └─────────────┴───────────────────────┘                   │
│                     │                                           │
│            ┌────────▼────────┐                                 │
│            │ Classify Food   │                                 │
│            │    Button       │                                 │
│            └────────┬────────┘                                 │
└─────────────────────┼──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                   SERVICE LAYER                                 │
│              (lib/services/)                                    │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │    FoodClassifierService                                  │ │
│  │    (food_classifier_service.dart)                        │ │
│  │                                                            │ │
│  │  • classifyImage(imagePath)                              │ │
│  │  • classifyMultipleImages(imagePaths[])                  │ │
│  │  • Handles API communication                             │ │
│  │  • Parses multiple response formats                      │ │
│  └──────────────────┬───────────────────────────────────────┘ │
│                     │                                           │
└─────────────────────┼──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                   CONFIGURATION                                 │
│              (lib/config/api_config.dart)                       │
│                                                                  │
│  • API URL: 'https://your-model.onrender.com/predict'         │
│  • API Key (optional)                                          │
│  • Timeout settings                                            │
└─────────────────────┬──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                   EXTERNAL API                                  │
│                (Your Render Deployment)                         │
│                                                                  │
│  POST /predict                                                  │
│  ├─ Input: multipart/form-data (image file)                   │
│  └─ Output: JSON                                               │
│       {                                                         │
│         "class": "pizza",                                      │
│         "confidence": 0.95,                                    │
│         "predictions": [...]                                   │
│       }                                                         │
└─────────────────────┬──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                   DATA MODELS                                   │
│              (lib/models/prediction_result.dart)                │
│                                                                  │
│  ┌────────────────────┐    ┌──────────────────────────────┐  │
│  │ PredictionResult   │    │     FoodPrediction           │  │
│  ├────────────────────┤    ├──────────────────────────────┤  │
│  │ • foodName         │    │ • topPrediction              │  │
│  │ • confidence       │    │ • top3Predictions[]          │  │
│  │ • fromJson()       │    │ • imagePath                  │  │
│  └────────────────────┘    └──────────────────────────────┘  │
└─────────────────────┬──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│              NUTRITION SERVICE                                  │
│           (lib/services/nutrition_service.dart)                 │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │  Nutrition Database (15+ foods)                          │ │
│  │  ┌────────────────────────────────────────────┐         │ │
│  │  │ Food Name → NutritionInfo                  │         │ │
│  │  │   • Calories                               │         │ │
│  │  │   • Protein, Carbs, Fat, Fiber            │         │ │
│  │  │   • Serving size                           │         │ │
│  │  └────────────────────────────────────────────┘         │ │
│  │                                                            │ │
│  │  Methods:                                                  │ │
│  │  • getNutritionInfo(foodName) → NutritionInfo            │ │
│  │  • getHealthSuggestions(nutrition) → String[]            │ │
│  └──────────────────────────────────────────────────────────┘ │
└─────────────────────┬──────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────────┐
│                   RESULTS SCREEN                                │
│              (lib/screens/results_screen.dart)                  │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │  For Each Image:                                          │ │
│  │  ┌────────────────────────────────────────────────┐     │ │
│  │  │  📷 Image Preview                              │     │ │
│  │  │  ─────────────────────────────────────────────  │     │ │
│  │  │  🍽️ PIZZA                         [95% ✓]     │     │ │
│  │  │  ─────────────────────────────────────────────  │     │ │
│  │  │  📊 Top 3:                                      │     │ │
│  │  │     🥇 1. Pizza      95%                       │     │ │
│  │  │     🥈 2. Pasta       3%                       │     │ │
│  │  │     🥉 3. Burger      2%                       │     │ │
│  │  │  ─────────────────────────────────────────────  │     │ │
│  │  │  🥗 Nutrition (per 100g):                      │     │ │
│  │  │     🔥 Calories: 285 kcal                      │     │ │
│  │  │     💪 Protein:  12g                           │     │ │
│  │  │     🍞 Carbs:    36g                           │     │ │
│  │  │     🧈 Fat:      10g                           │     │ │
│  │  │     🌾 Fiber:    2.3g                          │     │ │
│  │  │  ─────────────────────────────────────────────  │     │ │
│  │  │  💡 Health Suggestions:                         │     │ │
│  │  │     • High calorie food                        │     │ │
│  │  │     • High protein - good for muscles          │     │ │
│  │  │     • Consider portion control                 │     │ │
│  │  └────────────────────────────────────────────────┘     │ │
│  └──────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📊 Data Flow Sequence

```
1. User Action
   └─→ Select/Take Image
        └─→ Image stored in List<XFile>

2. Classification Trigger
   └─→ User clicks "Classify Food"
        └─→ _classifyImages() called

3. Service Processing
   └─→ classifyImage(imagePath)
        └─→ Create HTTP MultipartRequest
             └─→ Add image file
                  └─→ Send to API

4. API Processing
   └─→ Render receives image
        └─→ Model processes
             └─→ Returns predictions JSON

5. Response Parsing
   └─→ Parse JSON response
        └─→ Handle multiple formats
             └─→ Create PredictionResult objects
                  └─→ Sort by confidence
                       └─→ Build FoodPrediction

6. Nutrition Lookup
   └─→ getNutritionInfo(foodName)
        └─→ Search database
             └─→ Return NutritionInfo
                  └─→ Generate health suggestions

7. Display Results
   └─→ Navigate to ResultsScreen
        └─→ Show image + predictions
             └─→ Show nutrition data
                  └─→ Show health tips
```

---

## 🔄 Component Interactions

```
┌──────────────┐
│   main.dart  │◄──────────┐
└──────┬───────┘           │
       │                    │
       │ uses               │ navigates
       ▼                    │
┌──────────────────────┐   │
│ FoodClassifierService│   │
└──────┬───────────────┘   │
       │                    │
       │ calls              │
       ▼                    │
┌──────────────┐           │
│  API Config  │           │
└──────┬───────┘           │
       │                    │
       │ provides URL       │
       ▼                    │
┌──────────────┐           │
│  Render API  │           │
└──────┬───────┘           │
       │                    │
       │ returns data       │
       ▼                    │
┌──────────────────┐       │
│ PredictionResult │       │
└──────┬───────────┘       │
       │                    │
       ├──► NutritionService│
       │                    │
       └────────────────────┘
                 │
                 ▼
       ┌─────────────────┐
       │ ResultsScreen   │
       └─────────────────┘
```

---

## 🎯 State Management

```
FoodClassifierHome (StatefulWidget)
│
├─ State Variables:
│  ├─ List<XFile> _selectedImages      (User's picked images)
│  ├─ bool _isProcessing                (Loading state)
│  └─ String _statusMessage             (Loading message)
│
├─ Methods:
│  ├─ _pickImages(source)               (Image selection)
│  ├─ _classifyImages()                 (API call)
│  ├─ _clearImages()                    (Reset selection)
│  └─ _showErrorDialog(message)         (Error display)
│
└─ UI Updates:
   ├─ setState() on image selection
   ├─ setState() on processing start
   └─ Navigator.push() on completion
```

---

## 🌐 API Communication Flow

```
Flutter App                    Network                  Render Server
    │                             │                          │
    │  Create MultipartRequest    │                          │
    ├────────────────────────────►│                          │
    │                             │                          │
    │  Add image file             │                          │
    ├────────────────────────────►│                          │
    │                             │                          │
    │  Send POST request          │                          │
    ├────────────────────────────►│──────────────────────────►│
    │                             │                          │
    │                             │    Process with Model    │
    │                             │◄──────────────────────────┤
    │                             │                          │
    │  Receive JSON response      │                          │
    │◄────────────────────────────┤                          │
    │                             │                          │
    │  Parse & Create Objects     │                          │
    ├──────────────┐              │                          │
    │              │              │                          │
    │◄─────────────┘              │                          │
    │                             │                          │
    │  Navigate to Results        │                          │
    └─────────────┐               │                          │
                  │               │                          │
                  ▼               │                          │
           ResultsScreen          │                          │
```

---

## 🏗️ File Dependencies

```
main.dart
├── services/food_classifier_service.dart
│   ├── config/api_config.dart
│   ├── models/prediction_result.dart
│   └── package:http
├── screens/results_screen.dart
│   ├── models/prediction_result.dart
│   └── services/nutrition_service.dart
├── package:image_picker
└── package:flutter_spinkit

results_screen.dart
├── models/prediction_result.dart
├── services/nutrition_service.dart
└── dart:io (for File)

food_classifier_service.dart
├── config/api_config.dart
├── models/prediction_result.dart
├── package:http
├── dart:convert
└── dart:io
```

---

## 📦 Package Usage

```
pubspec.yaml
├── image_picker ^1.0.7
│   └── Used in: main.dart (image selection)
│
├── http ^1.2.0
│   └── Used in: food_classifier_service.dart (API calls)
│
├── cached_network_image ^3.3.1
│   └── Used in: (future enhancement for image caching)
│
└── flutter_spinkit ^5.2.0
    └── Used in: main.dart (loading animations)
```

---

## 🎨 UI Component Hierarchy

```
MaterialApp
└── FoodClassifierHome (StatefulWidget)
    └── Scaffold
        ├── AppBar
        │   └── Text("Food Classifier")
        │
        └── Body
            ├── _isProcessing? (Loading View)
            │   ├── SpinKitFoldingCube
            │   └── Text(statusMessage)
            │
            └── !_isProcessing? (Main View)
                └── SingleChildScrollView
                    └── Column
                        ├── Welcome Card
                        │   ├── Icon
                        │   ├── Title Text
                        │   └── Description Text
                        │
                        ├── Action Buttons Row
                        │   ├── Camera Button
                        │   └── Gallery Button
                        │
                        ├── Selected Images Section
                        │   ├── Header Row
                        │   │   ├── Text("Selected Images")
                        │   │   └── Clear Button
                        │   │
                        │   └── Horizontal ListView
                        │       └── Image.file (foreach image)
                        │
                        ├── Classify Button
                        │
                        └── Instructions Card
                            └── Step-by-step guide
```

---

**This architecture ensures:**
- 🎯 Clear separation of concerns
- 🔄 Easy to maintain and extend
- 🧪 Testable components
- 📱 Scalable structure
- 🎨 Clean code organization
