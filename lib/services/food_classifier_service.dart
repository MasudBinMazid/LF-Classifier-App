import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart' show MediaType;
import '../models/prediction_result.dart';
import '../config/api_config.dart';

class FoodClassifierService {
  static String get apiUrl => ApiConfig.apiUrl;

  /// Classifies a food image using the deployed model
  /// Returns a FoodPrediction with top prediction and top 3 predictions
  Future<FoodPrediction> classifyImage(String imagePath) async {
    try {
      // Prepare multipart request
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));

      // Read image file
      File imageFile = File(imagePath);
      List<int> imageBytes = await imageFile.readAsBytes();
      
      // Get filename from path (works on both Unix and Windows)
      String filename = imagePath.split(Platform.pathSeparator).last;
      if (filename.isEmpty || !filename.contains('.')) {
        // Fallback for unusual paths
        filename = 'image.jpg';
      }
      
      // Get file extension to determine content type
      String ext = filename.toLowerCase().split('.').last;
      String contentType = 'image/jpeg'; // Default
      if (ext == 'png') {
        contentType = 'image/png';
      } else if (ext == 'jpg' || ext == 'jpeg') {
        contentType = 'image/jpeg';
      } else if (ext == 'webp') {
        contentType = 'image/webp';
      }

      // Add image file to request with explicit content type
      var multipartFile = http.MultipartFile.fromBytes(
        'file', // Field name
        imageBytes,
        filename: filename,
        contentType: MediaType(contentType.split('/')[0], contentType.split('/')[1]),
      );
      request.files.add(multipartFile);

      // Send request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        // Parse response
        print('API Response: ${response.body}');
        var jsonResponse = json.decode(response.body);
        print('Parsed JSON: $jsonResponse');

        // Handle different possible response formats
        List<PredictionResult> predictions = [];

        if (jsonResponse is Map<String, dynamic>) {
          // Check for top5/top_5/top_3/top_predictions/top3 array first
          if (jsonResponse.containsKey('top5') && jsonResponse['top5'] is List) {
            for (var pred in jsonResponse['top5']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('top_5') && jsonResponse['top_5'] is List) {
            for (var pred in jsonResponse['top_5']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('top_3') && jsonResponse['top_3'] is List) {
            for (var pred in jsonResponse['top_3']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('top_predictions') && jsonResponse['top_predictions'] is List) {
            for (var pred in jsonResponse['top_predictions']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('top3') && jsonResponse['top3'] is List) {
            for (var pred in jsonResponse['top3']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('predictions') &&
              jsonResponse['predictions'] is List) {
            // Format: Array of predictions
            for (var pred in jsonResponse['predictions']) {
              predictions.add(PredictionResult.fromJson(pred));
            }
          } else if (jsonResponse.containsKey('prediction') && jsonResponse['prediction'] is Map) {
            // Format: Single prediction object wrapped
            predictions.add(PredictionResult.fromJson(jsonResponse['prediction']));
          } else if (jsonResponse.containsKey('predicted_class') ||
              jsonResponse.containsKey('class') ||
              jsonResponse.containsKey('food_name')) {
            // Format: Single prediction with confidence
            predictions.add(PredictionResult.fromJson(jsonResponse));
          }
        } else if (jsonResponse is List) {
          // Format: Direct array of predictions
          for (var pred in jsonResponse) {
            predictions.add(PredictionResult.fromJson(pred));
          }
        }

        // Sort by confidence (highest first)
        predictions.sort((a, b) => b.confidence.compareTo(a.confidence));

        // Get top 3 predictions
        var top3 = predictions.take(3).toList();

        // If we don't have enough predictions, create dummy ones
        while (top3.length < 3 && top3.isNotEmpty) {
          top3.add(
            PredictionResult(foodName: 'No prediction', confidence: 0.0),
          );
        }

        if (top3.isEmpty) {
          throw Exception('No predictions received from the model');
        }

        return FoodPrediction(
          topPrediction: top3.first,
          top3Predictions: top3,
          imagePath: imagePath,
        );
      } else {
        throw Exception(
          'Failed to classify image: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error classifying image: $e');
    }
  }

  /// Classifies multiple images
  Future<List<FoodPrediction>> classifyMultipleImages(
    List<String> imagePaths,
  ) async {
    List<FoodPrediction> results = [];

    for (var imagePath in imagePaths) {
      try {
        var prediction = await classifyImage(imagePath);
        results.add(prediction);
      } catch (e) {
        print('Error classifying image $imagePath: $e');
        // Continue with other images even if one fails
      }
    }

    return results;
  }

  /// Health check to wake up the server (Render free tier goes to sleep)
  Future<bool> healthCheck() async {
    try {
      final healthUrl = ApiConfig.apiUrl.replaceAll('/predict', '/health');
      final response = await http.get(Uri.parse(healthUrl)).timeout(
        const Duration(seconds: 10),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
