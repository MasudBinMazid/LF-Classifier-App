import 'package:flutter/material.dart';

class FoodDatabaseScreen extends StatefulWidget {
  const FoodDatabaseScreen({super.key});

  @override
  State<FoodDatabaseScreen> createState() => _FoodDatabaseScreenState();
}

class _FoodDatabaseScreenState extends State<FoodDatabaseScreen> {
  String _selectedRegion = 'All';
  final List<String> _regions = [
    'All',
    'Dhaka',
    'Chittagong',
    'Sylhet',
    'Rajshahi',
    'Khulna',
    'Barisal',
    'Rangpur',
    'Mymensingh',
  ];

  final List<Map<String, dynamic>> _foodDatabase = [
    {
      'name': 'Shorshe Ilish',
      'region': 'Dhaka',
      'image': '🐟',
      'calories': 310,
      'protein': 20.5,
      'carbs': 2.0,
      'fat': 24.0,
      'fiber': 0.0,
      'description': 'National dish of Bangladesh. Hilsa fish cooked in mustard gravy, especially popular during monsoon season.',
      'preparation': 'Hilsa pieces marinated with turmeric and salt, cooked with ground mustard paste, green chilies, and mustard oil.',
    },
    {
      'name': 'Morog Polao',
      'region': 'Dhaka',
      'image': '🍚',
      'calories': 215,
      'protein': 8.5,
      'carbs': 28.0,
      'fat': 7.5,
      'fiber': 1.2,
      'description': 'Traditional aromatic rice dish with chicken, a must-have at weddings and celebrations.',
      'preparation': 'Basmati rice cooked with chicken, ghee, aromatic spices like cardamom, cinnamon, and bay leaves.',
    },
    {
      'name': 'Kacchi Biryani',
      'region': 'Dhaka',
      'image': '🍛',
      'calories': 290,
      'protein': 12.0,
      'carbs': 32.0,
      'fat': 13.0,
      'fiber': 1.5,
      'description': 'Old Dhaka specialty biryani made with raw marinated meat and fragrant basmati rice.',
      'preparation': 'Raw marinated mutton layered with partially cooked rice, sealed and slow-cooked (dum method).',
    },
    {
      'name': 'Fuchka',
      'region': 'Dhaka',
      'image': '🥟',
      'calories': 125,
      'protein': 3.5,
      'carbs': 18.0,
      'fat': 4.5,
      'fiber': 1.8,
      'description': 'Popular street food - crispy hollow puris filled with spicy tamarind water and chickpeas.',
      'preparation': 'Deep-fried crispy shells filled with boiled chickpeas, potato, and tangy tamarind water.',
    },
    {
      'name': 'Chomchom',
      'region': 'Dhaka',
      'image': '🍮',
      'calories': 350,
      'protein': 6.5,
      'carbs': 48.0,
      'fat': 15.0,
      'fiber': 0.0,
      'description': 'Traditional sweet from Tangail and Porabari, cylindrical milk-based dessert.',
      'preparation': 'Made from chhana (cottage cheese), shaped into cylinders, cooked in sugar syrup.',
    },
    {
      'name': 'Singara',
      'region': 'Dhaka',
      'image': '🥟',
      'calories': 262,
      'protein': 4.8,
      'carbs': 30.0,
      'fat': 14.0,
      'fiber': 2.5,
      'description': 'Triangular deep-fried pastry filled with spiced vegetables, popular evening snack.',
      'preparation': 'Wheat flour dough stuffed with spiced potato mixture, deep-fried until golden and crispy.',
    },
    {
      'name': 'Chitol Macher Muithya',
      'region': 'Dhaka',
      'image': '🐟',
      'calories': 185,
      'protein': 14.0,
      'carbs': 8.0,
      'fat': 11.0,
      'fiber': 0.5,
      'description': 'Delicate fish balls made from Chitol fish, cooked in rich curry.',
      'preparation': 'Chitol fish minced with spices, shaped into balls, fried and cooked in curry.',
    },
    {
      'name': 'Mezban',
      'region': 'Chittagong',
      'image': '🍖',
      'calories': 320,
      'protein': 24.0,
      'carbs': 5.0,
      'fat': 23.0,
      'fiber': 1.0,
      'description': 'Traditional Chittagonian beef curry served at large gatherings and celebrations.',
      'preparation': 'Beef cooked with Chittagong special spice blend, mustard oil, and slow-cooked for hours.',
    },
    {
      'name': 'Shatkora Beef',
      'region': 'Chittagong',
      'image': '🍋',
      'calories': 295,
      'protein': 22.0,
      'carbs': 8.0,
      'fat': 20.0,
      'fiber': 2.0,
      'description': 'Unique Chittagong dish featuring beef cooked with citrus fruit shatkora.',
      'preparation': 'Beef curry enhanced with pieces of shatkora (wild citrus) giving tangy flavor.',
    },
    {
      'name': 'Shutki Bhuna',
      'region': 'Chittagong',
      'image': '🐟',
      'calories': 180,
      'protein': 28.0,
      'carbs': 3.0,
      'fat': 6.0,
      'fiber': 0.5,
      'description': 'Dried fish curry, a coastal specialty with intense flavors.',
      'preparation': 'Dried fish sautéed with onions, garlic, chilies, and traditional spices.',
    },
    {
      'name': 'Seven Layer Tea',
      'region': 'Sylhet',
      'image': '☕',
      'calories': 65,
      'protein': 2.0,
      'carbs': 12.0,
      'fat': 1.5,
      'fiber': 0.0,
      'description': 'Famous Sylheti tea with seven distinct colored layers, a tourist attraction.',
      'preparation': 'Multiple layers of tea with varying densities of milk and sugar carefully poured.',
    },
    {
      'name': 'Hatkora',
      'region': 'Sylhet',
      'image': '🍋',
      'calories': 45,
      'protein': 1.0,
      'carbs': 11.0,
      'fat': 0.3,
      'fiber': 2.5,
      'description': 'Wild citrus fruit unique to Sylhet region, used in meat curries.',
      'preparation': 'Used as souring agent in beef or chicken curry, adds distinctive tangy flavor.',
    },
    {
      'name': 'Pitha (various)',
      'region': 'Sylhet',
      'image': '🥞',
      'calories': 265,
      'protein': 4.5,
      'carbs': 42.0,
      'fat': 9.0,
      'fiber': 1.5,
      'description': 'Traditional rice cakes made during winter, various types available.',
      'preparation': 'Rice flour mixed with molasses or coconut, steamed or fried.',
    },
    {
      'name': 'Chingri Malai Curry',
      'region': 'Khulna',
      'image': '🦐',
      'calories': 245,
      'protein': 18.0,
      'carbs': 6.0,
      'fat': 17.0,
      'fiber': 0.5,
      'description': 'Prawns cooked in coconut milk cream, popular in coastal regions.',
      'preparation': 'Large prawns cooked with coconut milk, mild spices, creating creamy curry.',
    },
    {
      'name': 'Rupchanda Fry',
      'region': 'Khulna',
      'image': '🐟',
      'calories': 220,
      'protein': 22.0,
      'carbs': 8.0,
      'fat': 12.0,
      'fiber': 0.5,
      'description': 'Pomfret fish marinated and deep-fried, coastal delicacy.',
      'preparation': 'Pomfret marinated with turmeric, chili, salt, coated in flour and deep-fried.',
    },
    {
      'name': 'Panta Ilish',
      'region': 'Barisal',
      'image': '🐟',
      'calories': 285,
      'protein': 18.0,
      'carbs': 35.0,
      'fat': 8.0,
      'fiber': 1.0,
      'description': 'Traditional Bengali New Year dish - fermented rice with fried hilsa.',
      'preparation': 'Leftover rice soaked overnight in water, served with fried hilsa and green chilies.',
    },
    {
      'name': 'Bhorta (Mixed)',
      'region': 'Barisal',
      'image': '🥘',
      'calories': 95,
      'protein': 3.5,
      'carbs': 12.0,
      'fat': 4.0,
      'fiber': 3.5,
      'description': 'Mashed vegetable preparation, staple accompaniment with rice.',
      'preparation': 'Vegetables mashed with mustard oil, onions, green chilies, and salt.',
    },
    {
      'name': 'Chhana Murki',
      'region': 'Rajshahi',
      'image': '🍬',
      'calories': 380,
      'protein': 7.0,
      'carbs': 52.0,
      'fat': 16.0,
      'fiber': 0.0,
      'description': 'Sweet confection made from cottage cheese, caramelized in sugar.',
      'preparation': 'Chhana cubes cooked in thick sugar syrup until caramelized.',
    },
    {
      'name': 'Kalai Roti',
      'region': 'Rajshahi',
      'image': '🫓',
      'calories': 180,
      'protein': 8.5,
      'carbs': 28.0,
      'fat': 4.0,
      'fiber': 4.5,
      'description': 'Flatbread made from black gram flour, nutritious breakfast item.',
      'preparation': 'Black gram flour mixed with spices, rolled into flatbreads and cooked on griddle.',
    },
    {
      'name': 'Mango (Langra/Fazli)',
      'region': 'Rajshahi',
      'image': '🥭',
      'calories': 60,
      'protein': 0.8,
      'carbs': 15.0,
      'fat': 0.4,
      'fiber': 1.6,
      'description': 'Famous Rajshahi mangoes, considered among the best varieties in Bangladesh.',
      'preparation': 'Eaten fresh, used in desserts, or made into mango lassi and pickles.',
    },
    {
      'name': 'Roshmalai',
      'region': 'Mymensingh',
      'image': '🍮',
      'calories': 340,
      'protein': 8.0,
      'carbs': 45.0,
      'fat': 15.0,
      'fiber': 0.0,
      'description': 'Spongy cottage cheese discs in sweetened milk, Comilla specialty.',
      'preparation': 'Flattened chhana discs soaked in thick, creamy sweetened milk flavored with cardamom.',
    },
    {
      'name': 'Peda',
      'region': 'Mymensingh',
      'image': '🍬',
      'calories': 360,
      'protein': 6.5,
      'carbs': 50.0,
      'fat': 16.0,
      'fiber': 0.0,
      'description': 'Milk-based sweet, round shaped confection from Muktagacha.',
      'preparation': 'Reduced milk (khoya) mixed with sugar, flavored with cardamom, shaped into rounds.',
    },
    {
      'name': 'Bakarkhani',
      'region': 'Dhaka',
      'image': '🫓',
      'calories': 310,
      'protein': 8.0,
      'carbs': 48.0,
      'fat': 10.0,
      'fiber': 2.0,
      'description': 'Old Dhaka specialty thick flatbread, popular during Ramadan.',
      'preparation': 'Layered dough enriched with ghee, baked until crispy and flaky.',
    },
    {
      'name': 'Jalebi',
      'region': 'Dhaka',
      'image': '🌀',
      'calories': 425,
      'protein': 3.5,
      'carbs': 68.0,
      'fat': 16.0,
      'fiber': 0.0,
      'description': 'Spiral-shaped deep-fried sweet soaked in sugar syrup.',
      'preparation': 'Fermented batter piped in spirals, deep-fried, soaked in warm sugar syrup.',
    },
    {
      'name': 'Peyaju',
      'region': 'Dhaka',
      'image': '🧅',
      'calories': 245,
      'protein': 5.5,
      'carbs': 28.0,
      'fat': 12.0,
      'fiber': 2.8,
      'description': 'Onion fritters, popular iftar and tea-time snack.',
      'preparation': 'Sliced onions mixed with spiced gram flour batter, deep-fried until crispy.',
    },
    {
      'name': 'Dal (Lentil Curry)',
      'region': 'All',
      'image': '🍲',
      'calories': 116,
      'protein': 9.0,
      'carbs': 20.0,
      'fat': 0.5,
      'fiber': 8.0,
      'description': 'Staple lentil dish served with rice across Bangladesh.',
      'preparation': 'Lentils boiled with turmeric, tempered with garlic, onions, and dried red chilies.',
    },
    {
      'name': 'Alu Vorta',
      'region': 'All',
      'image': '🥔',
      'calories': 95,
      'protein': 2.5,
      'carbs': 18.0,
      'fat': 2.0,
      'fiber': 2.5,
      'description': 'Simple mashed potato preparation with mustard oil and spices.',
      'preparation': 'Boiled potatoes mashed with mustard oil, onions, green chilies, and salt.',
    },
    {
      'name': 'Bhapa Pitha',
      'region': 'All',
      'image': '🥟',
      'calories': 210,
      'protein': 4.0,
      'carbs': 35.0,
      'fat': 6.5,
      'fiber': 1.2,
      'description': 'Steamed rice cake filled with coconut and jaggery, winter specialty.',
      'preparation': 'Rice flour dough filled with coconut-jaggery mixture, steamed until fluffy.',
    },
    {
      'name': 'Puli Pitha',
      'region': 'All',
      'image': '🥟',
      'calories': 265,
      'protein': 3.8,
      'carbs': 45.0,
      'fat': 8.0,
      'fiber': 1.5,
      'description': 'Coconut-filled rice dumplings cooked in milk, winter dessert.',
      'preparation': 'Rice flour dumplings stuffed with coconut-jaggery, cooked in sweetened milk.',
    },
    {
      'name': 'Chicken Roast',
      'region': 'Dhaka',
      'image': '🍗',
      'calories': 280,
      'protein': 26.0,
      'carbs': 5.0,
      'fat': 18.0,
      'fiber': 0.5,
      'description': 'Spicy marinated chicken dish, popular at parties and celebrations.',
      'preparation': 'Chicken marinated in yogurt and spices, slow-cooked until tender with rich gravy.',
    },
    {
      'name': 'Egg Curry',
      'region': 'All',
      'image': '🥚',
      'calories': 155,
      'protein': 12.0,
      'carbs': 4.0,
      'fat': 10.5,
      'fiber': 1.0,
      'description': 'Simple and popular curry made with boiled eggs.',
      'preparation': 'Boiled eggs cooked in onion-tomato gravy with traditional spices.',
    },
    {
      'name': 'Mutton Leg Roast',
      'region': 'Dhaka',
      'image': '🍖',
      'calories': 340,
      'protein': 28.0,
      'carbs': 4.0,
      'fat': 24.0,
      'fiber': 0.5,
      'description': 'Tender mutton leg slow-cooked with aromatic spices.',
      'preparation': 'Mutton leg marinated overnight, slow-roasted with whole spices and yogurt.',
    },
    {
      'name': 'Shami Kabab',
      'region': 'Dhaka',
      'image': '🍔',
      'calories': 225,
      'protein': 18.0,
      'carbs': 8.0,
      'fat': 14.0,
      'fiber': 1.5,
      'description': 'Minced meat patties with lentils, popular appetizer.',
      'preparation': 'Minced meat mixed with lentils, spices, shaped into patties and shallow-fried.',
    },
    {
      'name': 'Tikka',
      'region': 'Dhaka',
      'image': '🍢',
      'calories': 195,
      'protein': 22.0,
      'carbs': 6.0,
      'fat': 9.0,
      'fiber': 1.0,
      'description': 'Marinated grilled meat chunks, popular street food and party dish.',
      'preparation': 'Meat chunks marinated in yogurt and spices, grilled on skewers.',
    },
    {
      'name': 'Jhalmuri',
      'region': 'Dhaka',
      'image': '🥜',
      'calories': 280,
      'protein': 8.0,
      'carbs': 42.0,
      'fat': 9.0,
      'fiber': 4.0,
      'description': 'Popular street snack made with puffed rice and spices.',
      'preparation': 'Puffed rice mixed with mustard oil, chanachur, onions, chilies, and tamarind.',
    },
    {
      'name': 'Kotkoti',
      'region': 'Dhaka',
      'image': '🍪',
      'calories': 385,
      'protein': 5.0,
      'carbs': 55.0,
      'fat': 17.0,
      'fiber': 0.5,
      'description': 'Crispy layered sweet biscuit, popular tea-time snack.',
      'preparation': 'Layered dough with sugar, deep-fried until golden and crispy.',
    },
    {
      'name': 'Pera Sondesh',
      'region': 'Dhaka',
      'image': '🍬',
      'calories': 355,
      'protein': 7.5,
      'carbs': 48.0,
      'fat': 15.5,
      'fiber': 0.0,
      'description': 'Milk-based sweet shaped like guava (pera), Magura specialty.',
      'preparation': 'Chhana cooked with sugar, shaped to resemble guava fruit.',
    },
    {
      'name': 'Chowmein',
      'region': 'Dhaka',
      'image': '🍜',
      'calories': 198,
      'protein': 7.0,
      'carbs': 28.0,
      'fat': 6.5,
      'fiber': 2.5,
      'description': 'Bangladeshi-style fried noodles with vegetables and meat.',
      'preparation': 'Boiled noodles stir-fried with vegetables, chicken/beef, and soy sauce.',
    },
    {
      'name': 'Rice (Plain)',
      'region': 'All',
      'image': '🍚',
      'calories': 130,
      'protein': 2.7,
      'carbs': 28.0,
      'fat': 0.3,
      'fiber': 0.4,
      'description': 'Staple food of Bangladesh, served with every meal.',
      'preparation': 'Rice washed and boiled or steamed until fluffy.',
    },
    {
      'name': 'Tea (Milk Tea)',
      'region': 'All',
      'image': '☕',
      'calories': 45,
      'protein': 1.8,
      'carbs': 6.5,
      'fat': 1.5,
      'fiber': 0.0,
      'description': 'Most popular beverage in Bangladesh, served throughout the day.',
      'preparation': 'Black tea boiled with milk, sugar, and sometimes spices like cardamom.',
    },
    {
      'name': 'Fried Chicken',
      'region': 'Dhaka',
      'image': '🍗',
      'calories': 246,
      'protein': 19.0,
      'carbs': 12.0,
      'fat': 14.0,
      'fiber': 0.5,
      'description': 'Crispy fried chicken, popular fast food item.',
      'preparation': 'Chicken pieces marinated with spices, coated in flour, and deep-fried.',
    },
    {
      'name': 'Chicken (Curry)',
      'region': 'All',
      'image': '🍛',
      'calories': 195,
      'protein': 18.0,
      'carbs': 5.0,
      'fat': 12.0,
      'fiber': 1.0,
      'description': 'Traditional chicken curry served with rice or bread.',
      'preparation': 'Chicken cooked in onion-tomato-based gravy with traditional Bengali spices.',
    },
    {
      'name': 'Burger',
      'region': 'Dhaka',
      'image': '🍔',
      'calories': 295,
      'protein': 15.0,
      'carbs': 30.0,
      'fat': 12.0,
      'fiber': 2.0,
      'description': 'Western-style burger popular in urban areas.',
      'preparation': 'Beef or chicken patty with vegetables, sauces in a bun.',
    },
    {
      'name': 'Pizza',
      'region': 'Dhaka',
      'image': '🍕',
      'calories': 266,
      'protein': 11.0,
      'carbs': 33.0,
      'fat': 10.0,
      'fiber': 2.0,
      'description': 'Italian-style pizza adapted to Bangladeshi taste.',
      'preparation': 'Flatbread topped with cheese, vegetables, meat, and baked.',
    },
    {
      'name': 'Shawarma',
      'region': 'Dhaka',
      'image': '🌯',
      'calories': 280,
      'protein': 20.0,
      'carbs': 26.0,
      'fat': 11.0,
      'fiber': 2.5,
      'description': 'Middle Eastern wrap popular as street food in cities.',
      'preparation': 'Grilled meat wrapped in flatbread with vegetables and sauces.',
    },
    {
      'name': 'French Fries',
      'region': 'Dhaka',
      'image': '🍟',
      'calories': 312,
      'protein': 3.8,
      'carbs': 41.0,
      'fat': 15.0,
      'fiber': 3.8,
      'description': 'Deep-fried potato strips, popular side dish.',
      'preparation': 'Potato strips deep-fried until golden and crispy, seasoned with salt.',
    },
    {
      'name': 'Chingri Vuna',
      'region': 'Khulna',
      'image': '🦐',
      'calories': 165,
      'protein': 20.0,
      'carbs': 4.0,
      'fat': 8.0,
      'fiber': 0.5,
      'description': 'Spicy dry prawn preparation, coastal specialty.',
      'preparation': 'Prawns cooked with minimal water, onions, and strong spices until dry.',
    },
    {
      'name': 'Paratha',
      'region': 'All',
      'image': '🫓',
      'calories': 280,
      'protein': 6.0,
      'carbs': 38.0,
      'fat': 12.0,
      'fiber': 2.0,
      'description': 'Flaky layered flatbread, popular breakfast item.',
      'preparation': 'Wheat dough layered with oil or ghee, rolled and cooked on griddle.',
    },
  ];

  List<Map<String, dynamic>> get _filteredFood {
    if (_selectedRegion == 'All') {
      return _foodDatabase;
    }
    return _foodDatabase.where((food) => food['region'] == _selectedRegion).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Database'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Region Filter
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.green.shade50,
            child: Row(
              children: [
                const Icon(Icons.filter_list, color: Colors.green),
                const SizedBox(width: 12),
                const Text(
                  'Filter by Region:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedRegion,
                    isExpanded: true,
                    items: _regions.map((String region) {
                      return DropdownMenuItem<String>(
                        value: region,
                        child: Text(region),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedRegion = newValue!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          // Food List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredFood.length,
              itemBuilder: (context, index) {
                final food = _filteredFood[index];
                return _buildFoodCard(food);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodCard(Map<String, dynamic> food) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showFoodDetails(food),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Food Icon/Image
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    food['image'],
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Food Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food['name'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          food['region'],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(Icons.local_fire_department, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          '${food['calories']} kcal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  void _showFoodDetails(Map<String, dynamic> food) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: controller,
            padding: const EdgeInsets.all(20),
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Food Icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      food['image'],
                      style: const TextStyle(fontSize: 64),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Food Name
              Text(
                food['name'],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Region
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, size: 18, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    food['region'],
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Description
              Text(
                food['description'],
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 24),
              // Nutrition Facts
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🥗 Nutrition Facts (per 100g)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildNutritionRow('🔥 Calories', '${food['calories']} kcal'),
                    _buildNutritionRow('💪 Protein', '${food['protein']}g'),
                    _buildNutritionRow('🍞 Carbs', '${food['carbs']}g'),
                    _buildNutritionRow('🧈 Fat', '${food['fat']}g'),
                    _buildNutritionRow('🌾 Fiber', '${food['fiber']}g'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Preparation
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '👨‍🍳 How It\'s Made',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      food['preparation'],
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 15)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
