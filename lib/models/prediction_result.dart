class PredictionResult {
  final String foodName;
  final double confidence;

  PredictionResult({required this.foodName, required this.confidence});

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      foodName: json['class'] ?? 
                json['food_name'] ?? 
                json['predicted_class'] ??
                json['label'] ?? 
                json['name'] ?? 
                'Unknown',
      confidence: (json['confidence'] ?? 
                   json['score'] ?? 
                   json['probability'] ??
                   0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'foodName': foodName, 'confidence': confidence};
  }

  String get confidencePercentage =>
      '${(confidence * 100).toStringAsFixed(2)}%';
}

class FoodPrediction {
  final PredictionResult topPrediction;
  final List<PredictionResult> top3Predictions;
  final String imagePath;

  FoodPrediction({
    required this.topPrediction,
    required this.top3Predictions,
    required this.imagePath,
  });
}
