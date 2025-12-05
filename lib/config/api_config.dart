/// API Configuration
/// Update this file with your Render API URL
class ApiConfig {
  // TODO: Replace this with your actual Render API endpoint
  // Example: 'https://your-model-name.onrender.com/predict'
  static const String apiUrl =
      'https://local-food-classifier.onrender.com/predict';

  // If your API requires authentication, add your API key here
  static const String apiKey = '';

  // Timeout duration for API requests (in seconds)
  static const int timeoutSeconds = 30;

  // Maximum number of images to process at once
  static const int maxBatchSize = 5;
}
