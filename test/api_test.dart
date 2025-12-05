import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

/// Simple API tester to verify your Render endpoint is working
/// Run this file independently to test your API
void main() async {
  // TODO: Replace with your actual API URL
  const String apiUrl = 'YOUR_RENDER_API_URL_HERE';
  
  // TODO: Replace with path to a test image
  const String testImagePath = 'path/to/test/food_image.jpg';
  
  print('🧪 Testing Food Classifier API...');
  print('API URL: $apiUrl');
  print('Test Image: $testImagePath');
  print('─' * 50);
  
  try {
    // Check if image exists
    final imageFile = File(testImagePath);
    if (!await imageFile.exists()) {
      print('❌ Error: Test image not found at $testImagePath');
      print('Please update testImagePath with a valid image path');
      return;
    }
    
    print('✓ Test image found');
    print('📤 Sending request to API...');
    
    // Create multipart request
    var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
    var multipartFile = await http.MultipartFile.fromPath(
      'file',
      testImagePath,
    );
    request.files.add(multipartFile);
    
    // Send request
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    
    print('─' * 50);
    print('📥 Response received!');
    print('Status Code: ${response.statusCode}');
    print('─' * 50);
    
    if (response.statusCode == 200) {
      print('✅ SUCCESS! API is working correctly');
      print('\n📊 Response Body:');
      
      // Pretty print JSON
      try {
        var jsonResponse = json.decode(response.body);
        var prettyJson = JsonEncoder.withIndent('  ').convert(jsonResponse);
        print(prettyJson);
      } catch (e) {
        print(response.body);
      }
      
      print('\n✓ Your API is ready to use with the app!');
      print('✓ Update lib/config/api_config.dart with this URL');
      
    } else {
      print('❌ ERROR: API returned status code ${response.statusCode}');
      print('Response: ${response.body}');
      print('\n🔍 Troubleshooting:');
      print('  - Check if your Render service is running');
      print('  - Verify the API URL is correct');
      print('  - Check your API logs on Render dashboard');
    }
    
  } catch (e) {
    print('❌ ERROR: $e');
    print('\n🔍 Troubleshooting:');
    print('  - Check your internet connection');
    print('  - Verify the API URL is correct and accessible');
    print('  - Make sure your Render service is deployed and running');
  }
}
