import 'package:flutter/material.dart';

class BlogScreen extends StatelessWidget {
  BlogScreen({super.key});

  final List<Map<String, dynamic>> _blogPosts = [
    {
      'title': 'The Rich Heritage of Bangladeshi Cuisine',
      'image': '🇧🇩',
      'date': 'November 15, 2024',
      'author': 'Food Culture Team',
      'excerpt':
          'Explore the diverse and flavorful world of Bangladeshi food, from traditional rice dishes to mouth-watering sweets.',
      'content': '''
Bangladesh has a rich culinary heritage that reflects its history, geography, and cultural diversity. The cuisine is characterized by its subtle yet complex flavors, with an emphasis on fish, rice, and lentils as staple foods.

**Regional Diversity**
Each region of Bangladesh has its own unique culinary traditions. Dhaka is famous for its Mughlai-influenced biryanis and kebabs, while Chittagong is known for its spicy beef dishes and unique use of dried fish. The coastal areas of Khulna and Barisal are renowned for their seafood preparations, particularly prawns and hilsa fish.

**The Role of Rice**
Rice is the cornerstone of Bangladeshi cuisine, served with almost every meal. From plain steamed rice to elaborate biryanis and pulaos, rice dishes are prepared in countless ways across the country.

**Sweet Traditions**
Bangladesh is also famous for its milk-based sweets. Each region has its specialty - Roshmalai from Comilla, Chomchom from Tangail, and Pera Sondesh from Magura are just a few examples of the country's rich dessert culture.
      ''',
    },
    {
      'title': 'Hilsa: The King of Fish in Bangladesh',
      'image': '🐟',
      'date': 'October 28, 2024',
      'author': 'Culinary Experts',
      'excerpt':
          'Discover why Hilsa fish holds a special place in Bengali hearts and how it\'s prepared in traditional ways.',
      'content': '''
Hilsa (Ilish) is not just a fish in Bangladesh - it's a cultural icon. This silvery fish with its distinctive taste is the national fish of Bangladesh and holds a special place in Bengali cuisine and culture.

**Why is Hilsa Special?**
Hilsa is prized for its unique, rich flavor and delicate texture. The fish is full of tiny bones, which doesn't deter its fans but rather adds to the eating experience. The best hilsa comes during the monsoon season (July-September) when the fish migrate upstream to spawn.

**Traditional Preparations**
The most celebrated hilsa dish is "Shorshe Ilish" - hilsa cooked in mustard paste. The pungent mustard perfectly complements the rich, oily fish. Other popular preparations include "Bhapa Ilish" (steamed hilsa) and "Panta Ilish" (hilsa with fermented rice), traditionally eaten during Bengali New Year.

**Cultural Significance**
Serving hilsa at gatherings is considered a mark of hospitality and celebration. The first hilsa of the season is eagerly awaited, and its arrival in markets is a cause for celebration across Bangladesh.
      ''',
    },
    {
      'title': 'Street Food Culture: From Fuchka to Chotpoti',
      'image': '🥟',
      'date': 'October 10, 2024',
      'author': 'Street Food Chronicles',
      'excerpt':
          'Take a journey through Bangladesh\'s vibrant street food scene and discover the flavors that define urban food culture.',
      'content': '''
Bangladesh's street food culture is a vibrant tapestry of flavors, aromas, and experiences. From bustling Dhaka streets to small town corners, street food vendors serve up delicious snacks that are an integral part of daily life.

**Fuchka: The Undisputed Champion**
Fuchka (also known as Pani Puri in India) reigns supreme in Bangladesh's street food hierarchy. These crispy, hollow puris filled with spicy tamarind water and chickpeas are addictive. Each vendor has their own secret recipe for the tamarind water (tok jol), making every fuchka experience unique.

**Jhalmuri: The Quick Snack**
This spicy puffed rice mixture is the ultimate quick snack. Mixed fresh in front of you with mustard oil, chanachur, onions, chilies, and coriander, jhalmuri is cheap, tasty, and available on almost every street corner.

**Chotpoti and Ghugni**
These chickpea-based dishes are hearty street food options. Chotpoti combines boiled chickpeas with tamarind sauce, while ghugni is a spiced yellow pea curry. Both are typically topped with chopped onions, chilies, and coriander.

**Safety Tips**
While street food is delicious, it's important to choose vendors with good hygiene practices. Look for busy stalls with high turnover, as this usually means fresher ingredients and better food safety.
      ''',
    },
    {
      'title': 'Pitha: Winter\'s Sweet Gift',
      'image': '🥞',
      'date': 'September 22, 2024',
      'author': 'Traditional Foods',
      'excerpt':
          'Learn about the traditional rice cakes that mark the winter season in Bangladesh and their cultural importance.',
      'content': '''
Pitha is a general term for various types of traditional rice cakes that are an integral part of Bengali culture, especially during the winter months (Poush and Magh in the Bengali calendar).

**Types of Pitha**
There are countless varieties of pitha, each with its unique preparation method and filling:

- **Bhapa Pitha**: Steamed rice cakes with a coconut-jaggery filling
- **Puli Pitha**: Rice dumplings filled with sweet coconut, cooked in milk
- **Patishapta**: Thin rice flour crepes rolled with coconut filling
- **Chitoi Pitha**: Fermented rice pancakes with a distinctive sour taste
- **Nakshi Pitha**: Decorative fried pithas with artistic patterns

**Cultural Significance**
Making pitha is often a communal activity, bringing families together. In rural areas, women gather to make various types of pitha, sharing recipes and techniques passed down through generations.

**Modern Revival**
While urbanization has reduced the tradition of making pitha at home, there's been a recent revival of interest. Pitha festivals and specialized pitha restaurants are helping keep this tradition alive.
      ''',
    },
    {
      'title': 'Health Benefits of Traditional Bengali Spices',
      'image': '🌶️',
      'date': 'September 5, 2024',
      'author': 'Nutrition Team',
      'excerpt':
          'Discover the health benefits hidden in everyday Bengali spices and how they contribute to wellness.',
      'content': '''
Bengali cuisine is not just delicious - it's also packed with spices that offer numerous health benefits. These spices have been used for centuries not just for flavor but also for their medicinal properties.

**Turmeric (Holud)**
The golden spice is a staple in Bengali cooking. Turmeric contains curcumin, a powerful anti-inflammatory compound. It's traditionally used in fish and meat dishes, and a pinch is added to almost every curry.

**Mustard (Shorshe)**
Mustard seeds and oil are fundamental to Bengali cuisine. Mustard is rich in omega-3 fatty acids and has antibacterial properties. The pungent mustard paste used in fish preparations is not just tasty but also aids digestion.

**Panch Phoron (Five Spices)**
This quintessential Bengali spice blend contains cumin, fennel, fenugreek, nigella, and black mustard seeds. Each component offers health benefits:
- Cumin aids digestion
- Fennel freshens breath and reduces bloating
- Fenugreek helps regulate blood sugar
- Nigella boosts immunity
- Black mustard has anti-inflammatory properties

**Ginger and Garlic**
Both are used liberally in Bengali cooking. Ginger aids digestion and reduces nausea, while garlic supports heart health and has antimicrobial properties.

**Green Chilies**
A must in most Bengali dishes, green chilies are rich in vitamin C and can boost metabolism. They also add the signature heat to many preparations.
      ''',
    },
    {
      'title': 'The Art of Making Biryani: A Culinary Journey',
      'image': '🍛',
      'date': 'August 18, 2024',
      'author': 'Master Chefs',
      'excerpt':
          'Uncover the secrets behind Bangladesh\'s beloved biryani and what makes it different from other South Asian versions.',
      'content': '''
Biryani in Bangladesh is more than just a rice dish - it's an art form, a celebration food, and a source of regional pride. The most famous is Dhaka's Kacchi Biryani, which has its own unique characteristics.

**What Makes Kacchi Biryani Special?**
Unlike other biryanis where meat is pre-cooked, Kacchi (meaning raw) Biryani uses raw marinated meat. The meat and partially cooked rice are layered in a pot, sealed with dough, and cooked on slow heat (dum). This allows all flavors to meld together perfectly.

**The Perfect Rice**
Authentic biryani uses aged Basmati rice. The aging process reduces moisture content and allows the rice to absorb more flavors while maintaining separate grains. The rice is only partially cooked (70%) before layering with meat.

**Spice Balance**
A good biryani needs the right balance of spices. Common spices include cardamom, cinnamon, bay leaves, mace, and nutmeg. The meat is marinated in yogurt with ginger-garlic paste and these spices for several hours.

**The Dum Process**
The sealed pot is placed on very low heat, with some burning coals placed on top of the lid. This creates an oven-like effect, cooking the biryani evenly from all sides while keeping all the steam and aromas inside.

**Regional Variations**
While Dhaka's Kacchi is most famous, other regions have their versions. Chittagong's Mejbani-style biryani is spicier, while Sylhet has its own unique preparation methods.
      ''',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Blog'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _blogPosts.length,
        itemBuilder: (context, index) {
          final post = _blogPosts[index];
          return _buildBlogCard(context, post);
        },
      ),
    );
  }

  Widget _buildBlogCard(BuildContext context, Map<String, dynamic> post) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showBlogPost(context, post),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Blog Image
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Text(
                  post['image'],
                  style: const TextStyle(fontSize: 80),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post['title'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.person, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        post['author'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        post['date'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    post['excerpt'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        'Read more',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        size: 14,
                        color: Colors.green[700],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBlogPost(BuildContext context, Map<String, dynamic> post) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlogDetailScreen(post: post),
      ),
    );
  }
}

class BlogDetailScreen extends StatelessWidget {
  final Map<String, dynamic> post;

  const BlogDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blog Post'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Blog Image
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
              ),
              child: Center(
                child: Text(
                  post['image'],
                  style: const TextStyle(fontSize: 100),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    post['title'],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Meta info
                  Row(
                    children: [
                      Icon(Icons.person, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        post['author'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        post['date'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  // Content
                  Text(
                    post['content'],
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.8,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
