import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Icon
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.green.shade200, width: 2),
                ),
                child: const Center(
                  child: Text(
                    '🍎',
                    style: TextStyle(fontSize: 64),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // App Name
            const Center(
              child: Text(
                'LF Classifier',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Local Food Classification App',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: const Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 24),
            // About Section
            _buildSectionTitle('📱 About the App'),
            const SizedBox(height: 12),
            _buildParagraph(
              'LF Classifier is an innovative mobile application designed to identify and classify traditional Bangladeshi foods using advanced machine learning technology. Simply take a photo of any food item, and our AI-powered system will recognize it and provide detailed nutritional information.',
            ),
            const SizedBox(height: 24),
            // Features Section
            _buildSectionTitle('✨ Key Features'),
            const SizedBox(height: 12),
            _buildFeatureItem(
              '📸 Food Recognition',
              'Capture or upload images of food items for instant classification',
            ),
            _buildFeatureItem(
              '🎯 High Accuracy',
              'Advanced deep learning model trained on 33 Bangladeshi food categories',
            ),
            _buildFeatureItem(
              '📊 Confidence Levels',
              'Adjustable confidence threshold to ensure reliable predictions',
            ),
            _buildFeatureItem(
              '🥗 Nutrition Information',
              'Comprehensive nutritional data for all identified foods',
            ),
            _buildFeatureItem(
              '📍 Regional Information',
              'Learn about the regional origins and cultural significance of each dish',
            ),
            _buildFeatureItem(
              '👨‍🍳 Preparation Methods',
              'Discover traditional cooking methods and recipes',
            ),
            _buildFeatureItem(
              '💡 Health Tips',
              'Get personalized health suggestions for each food item',
            ),
            _buildFeatureItem(
              '📚 Food Database',
              'Browse through an extensive database of 50+ Bangladeshi foods',
            ),
            _buildFeatureItem(
              '📝 Food Blog',
              'Read interesting articles about Bangladeshi cuisine and food culture',
            ),
            const SizedBox(height: 24),
            // FYDP Section
            _buildSectionTitle('🎓 Final Year Design Project (FYDP)'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildParagraph(
                    'This application is developed as part of our Final Year Design Project (FYDP), demonstrating the practical application of deep learning and mobile development technologies in solving real-world problems.',
                  ),
                  const SizedBox(height: 12),
                  _buildParagraph(
                    'The project aims to preserve and promote Bangladeshi food culture through technology, making it easier for people to identify, learn about, and appreciate traditional dishes.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Technology Section
            _buildSectionTitle('🔧 Technology Stack'),
            const SizedBox(height: 12),
            _buildTechItem('Frontend', 'Flutter (Dart)'),
            _buildTechItem('Backend', 'Python FastAPI'),
            _buildTechItem('Machine Learning', 'Deep Learning CNN Model'),
            _buildTechItem('Deployment', 'Render Cloud Platform'),
            _buildTechItem('Image Processing', 'TensorFlow/PyTorch'),
            const SizedBox(height: 24),
            // How it Works Section
            _buildSectionTitle('⚙️ How It Works'),
            const SizedBox(height: 12),
            _buildStepItem('1', 'Take or upload a photo of any Bangladeshi food'),
            _buildStepItem('2', 'Our AI model processes the image and identifies the food'),
            _buildStepItem('3', 'View top 3 predictions with confidence levels'),
            _buildStepItem('4', 'Access detailed nutrition facts and cultural information'),
            _buildStepItem('5', 'Learn how the dish is traditionally prepared'),
            const SizedBox(height: 24),
            // Supported Foods Section
            _buildSectionTitle('🍽️ Supported Food Categories'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFoodChip('Shorshe Ilish'),
                  _buildFoodChip('Biryani'),
                  _buildFoodChip('Fuchka'),
                  _buildFoodChip('Singara'),
                  _buildFoodChip('Pitha'),
                  _buildFoodChip('Roshmalai'),
                  _buildFoodChip('Chomchom'),
                  _buildFoodChip('Paratha'),
                  _buildFoodChip('Dal'),
                  _buildFoodChip('And 24 more...'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Contact Section
            _buildSectionTitle('📞 Contact & Support'),
            const SizedBox(height: 12),
            _buildParagraph(
              'For questions, feedback, or support, please reach out to our development team. We value your input and are continuously working to improve the app.',
            ),
            const SizedBox(height: 24),
            // Disclaimer
            _buildSectionTitle('⚠️ Disclaimer'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: _buildParagraph(
                'The nutritional information provided is for educational purposes only and should not replace professional dietary advice. The AI predictions are based on visual recognition and may not always be 100% accurate. Please verify important dietary information with qualified nutritionists.',
              ),
            ),
            const SizedBox(height: 32),
            // Footer
            Center(
              child: Column(
                children: [
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    '© 2025 LF Classifier',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      children: [
                        const TextSpan(text: 'Made by '),
                        TextSpan(
                          text: 'Masud',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final Uri url = Uri.parse('https://github.com/masudbinmazid');
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url, mode: LaunchMode.externalApplication);
                              }
                            },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.green,
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        height: 1.6,
      ),
      textAlign: TextAlign.justify,
    );
  }

  Widget _buildFeatureItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(String number, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade300),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
