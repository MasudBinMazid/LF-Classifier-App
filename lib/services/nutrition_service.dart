class NutritionInfo {
  final String foodName;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final String servingSize;
  final String region;
  final String howToMake;
  final List<String> healthTips;

  NutritionInfo({
    required this.foodName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.servingSize,
    required this.region,
    required this.howToMake,
    required this.healthTips,
  });
}

class NutritionService {
  // Comprehensive nutrition database for Bangladeshi foods (per 100g)
  static final Map<String, NutritionInfo> _nutritionDatabase = {
    'alu vorta': NutritionInfo(
      foodName: 'Alu Vorta',
      calories: 95,
      protein: 2.1,
      carbs: 18.5,
      fat: 2.5,
      fiber: 2.3,
      servingSize: '100g',
      region: 'Popular across Bangladesh, especially in rural areas',
      howToMake: 'Boil potatoes until soft, mash them, and mix with mustard oil, green chilies, onions, salt, and coriander leaves. Some add garlic for extra flavor.',
      healthTips: [
        '✓ Good source of vitamin C and potassium',
        '✓ Low in calories, suitable for weight management',
        '✓ Mustard oil provides healthy omega-3 fatty acids',
        'Avoid excessive oil to keep it heart-healthy'
      ],
    ),
    'bakorkhani': NutritionInfo(
      foodName: 'Bakorkhani',
      calories: 385,
      protein: 8.5,
      carbs: 58.0,
      fat: 13.0,
      fiber: 2.1,
      servingSize: '100g',
      region: 'Old Dhaka specialty, popular during Ramadan',
      howToMake: 'Made from refined flour, ghee, milk, and sugar. Dough is layered with ghee, rolled thin, and baked in a clay oven (tandoor) until crispy and flaky.',
      healthTips: [
        '⚠️ High in calories and carbs - consume in moderation',
        '⚠️ Contains saturated fat from ghee',
        'Best paired with tea and enjoyed occasionally',
        'Good energy source for breaking fast during Ramadan'
      ],
    ),
    'bhapa': NutritionInfo(
      foodName: 'Bhapa',
      calories: 245,
      protein: 18.5,
      carbs: 8.2,
      fat: 16.0,
      fiber: 1.2,
      servingSize: '100g',
      region: 'Traditional across Bangladesh, especially Sylhet',
      howToMake: 'Fish (typically hilsa or rui) marinated with mustard paste, green chilies, turmeric, and salt, then steamed in banana leaves or aluminum foil.',
      healthTips: [
        '✓ Excellent source of protein and omega-3 fatty acids',
        '✓ Steaming preserves nutrients better than frying',
        '✓ Mustard has anti-inflammatory properties',
        'Low in carbs, suitable for diabetics'
      ],
    ),
    'burger': NutritionInfo(
      foodName: 'Burger',
      calories: 295,
      protein: 17.0,
      carbs: 24.0,
      fat: 14.0,
      fiber: 1.5,
      servingSize: '100g',
      region: 'Urban areas, popular fast food in Dhaka and Chittagong',
      howToMake: 'Grilled or fried beef/chicken patty served in a bun with lettuce, tomato, onion, cheese, and sauces. Local variations include spicy chicken and beef burgers.',
      healthTips: [
        '⚠️ High in calories and saturated fat',
        'Choose grilled over fried patties',
        'Add more vegetables for fiber',
        'Limit consumption to occasional treats'
      ],
    ),
    'chicken': NutritionInfo(
      foodName: 'Chicken',
      calories: 165,
      protein: 31.0,
      carbs: 0.0,
      fat: 3.6,
      fiber: 0.0,
      servingSize: '100g',
      region: 'Widely consumed across Bangladesh',
      howToMake: 'Can be prepared in various ways - curry, roasted, fried, or grilled. Common preparation includes cooking with onions, garlic, ginger, and spices.',
      healthTips: [
        '✓ Excellent lean protein source',
        '✓ Low in fat when skinless',
        '✓ Rich in vitamins B6 and B12',
        'Choose grilled or boiled over fried preparations'
      ],
    ),
    'chicken roast': NutritionInfo(
      foodName: 'Chicken Roast',
      calories: 280,
      protein: 26.5,
      carbs: 5.5,
      fat: 17.0,
      fiber: 0.8,
      servingSize: '100g',
      region: 'Popular in Dhaka and urban areas, wedding/party dish',
      howToMake: 'Chicken marinated in yogurt, ginger-garlic paste, and spices, then deep-fried and cooked in a rich gravy with potatoes, eggs, and aromatic spices.',
      healthTips: [
        '⚠️ High in calories and fat due to frying',
        '✓ Good protein content',
        'Consume in moderation',
        'Remove excess oil before eating'
      ],
    ),
    'chingri vuna': NutritionInfo(
      foodName: 'Chingri Vuna',
      calories: 195,
      protein: 24.0,
      carbs: 6.5,
      fat: 8.5,
      fiber: 1.5,
      servingSize: '100g',
      region: 'Coastal areas - Khulna, Barisal, Chittagong',
      howToMake: 'Prawns sautéed with onions, garlic, ginger, tomatoes, and spices in mustard oil. Cooked until the masala thickens and coats the prawns.',
      healthTips: [
        '✓ Excellent source of protein and omega-3',
        '✓ Rich in selenium and vitamin B12',
        '✓ Low in carbohydrates',
        '⚠️ High in cholesterol - consume moderately if at risk'
      ],
    ),
    'chomchom': NutritionInfo(
      foodName: 'Chomchom',
      calories: 350,
      protein: 6.5,
      carbs: 52.0,
      fat: 13.0,
      fiber: 0.2,
      servingSize: '100g',
      region: 'Tangail and Porabari are famous for authentic Chomchom',
      howToMake: 'Made from chhana (cottage cheese) mixed with semolina, shaped into ovals, and soaked in sugar syrup flavored with cardamom and rose water.',
      healthTips: [
        '⚠️ Very high in sugar and calories',
        '⚠️ Not suitable for diabetics',
        'Consume as an occasional treat only',
        'Contains some protein from milk'
      ],
    ),
    'chowmein': NutritionInfo(
      foodName: 'Chowmein',
      calories: 198,
      protein: 6.5,
      carbs: 28.5,
      fat: 6.8,
      fiber: 2.4,
      servingSize: '100g',
      region: 'Popular street food in Dhaka, Chittagong, and Sylhet',
      howToMake: 'Stir-fried noodles with vegetables (cabbage, carrots, capsicum), chicken or egg, and soy sauce. Cooked on high heat in a wok.',
      healthTips: [
        '✓ Moderate calorie content',
        '✓ Contains vegetables providing vitamins',
        'Choose whole wheat noodles for more fiber',
        'Control oil quantity to reduce fat'
      ],
    ),
    'dal': NutritionInfo(
      foodName: 'Dal',
      calories: 116,
      protein: 9.0,
      carbs: 20.0,
      fat: 0.5,
      fiber: 7.9,
      servingSize: '100g',
      region: 'Staple food across all regions of Bangladesh',
      howToMake: 'Lentils boiled with turmeric and salt, then tempered with onions, garlic, and spices fried in oil. Common varieties include masoor, moong, and chana dal.',
      healthTips: [
        '✓ Excellent plant-based protein source',
        '✓ High in fiber, aids digestion',
        '✓ Rich in iron and folate',
        '✓ Low in fat and calories',
        'Perfect for vegetarians and weight management'
      ],
    ),
    'egg curry': NutritionInfo(
      foodName: 'Egg Curry',
      calories: 185,
      protein: 11.5,
      carbs: 8.5,
      fat: 12.0,
      fiber: 2.1,
      servingSize: '100g',
      region: 'Popular across Bangladesh, especially as a breakfast item',
      howToMake: 'Boiled eggs cooked in onion-tomato gravy with ginger, garlic, and spices (turmeric, cumin, coriander, chili powder). Often garnished with coriander leaves.',
      healthTips: [
        '✓ Good source of complete protein',
        '✓ Contains vitamins A, D, E, and B12',
        '✓ Affordable protein option',
        '⚠️ Moderate fat content - control oil quantity'
      ],
    ),
    'french fries': NutritionInfo(
      foodName: 'French Fries',
      calories: 312,
      protein: 3.4,
      carbs: 41.0,
      fat: 15.0,
      fiber: 3.8,
      servingSize: '100g',
      region: 'Urban fast food centers across Bangladesh',
      howToMake: 'Potatoes cut into strips and deep-fried until golden and crispy. Often seasoned with salt and served with ketchup or mayonnaise.',
      healthTips: [
        '⚠️ High in calories and unhealthy fats',
        '⚠️ Deep-fried, increases trans fat content',
        'Contains acrylamide when overcooked',
        'Limit consumption to occasional treats',
        'Baked version is a healthier alternative'
      ],
    ),
    'fried chicken': NutritionInfo(
      foodName: 'Fried Chicken',
      calories: 320,
      protein: 24.0,
      carbs: 12.5,
      fat: 20.0,
      fiber: 0.8,
      servingSize: '100g',
      region: 'Popular fast food in Dhaka, Chittagong, and Sylhet',
      howToMake: 'Chicken pieces marinated in spices, coated with flour batter, and deep-fried until crispy. Local versions include spicy marinades with chili and garlic.',
      healthTips: [
        '⚠️ Very high in calories and fat',
        '✓ Good protein content',
        'Remove skin to reduce fat',
        'Consume rarely, choose grilled alternatives',
        'High sodium content'
      ],
    ),
    'fuchka': NutritionInfo(
      foodName: 'Fuchka',
      calories: 125,
      protein: 3.8,
      carbs: 22.0,
      fat: 2.5,
      fiber: 2.8,
      servingSize: '100g',
      region: 'Street food popular everywhere, especially Dhaka and Chittagong',
      howToMake: 'Crispy hollow puris filled with spiced tamarind water, boiled chickpeas, potatoes, onions, and coriander. The tangy, spicy water is the key element.',
      healthTips: [
        '✓ Relatively low in calories',
        '⚠️ Hygiene concerns with street vendors',
        'Ensure clean water is used',
        'Good source of carbs for energy',
        'Tamarind aids digestion'
      ],
    ),
    'jalebi': NutritionInfo(
      foodName: 'Jalebi',
      calories: 425,
      protein: 3.5,
      carbs: 65.0,
      fat: 16.0,
      fiber: 0.5,
      servingSize: '100g',
      region: 'Popular sweet across Bangladesh, especially during festivals',
      howToMake: 'Batter made from refined flour fermented overnight, then piped in circular shapes into hot oil and deep-fried. Immediately soaked in sugar syrup flavored with cardamom and saffron.',
      healthTips: [
        '⚠️ Extremely high in sugar and calories',
        '⚠️ Deep-fried, high in unhealthy fats',
        '⚠️ Not suitable for diabetics',
        'Consume only on special occasions',
        'Can cause blood sugar spikes'
      ],
    ),
    'jhalmuri': NutritionInfo(
      foodName: 'Jhalmuri',
      calories: 280,
      protein: 6.5,
      carbs: 52.0,
      fat: 5.5,
      fiber: 4.2,
      servingSize: '100g',
      region: 'Popular street snack in Dhaka, Chittagong, and all urban areas',
      howToMake: 'Puffed rice mixed with chopped onions, tomatoes, green chilies, mustard oil, chanachur, peanuts, and coriander. Seasoned with salt and lime juice.',
      healthTips: [
        '✓ Low in fat and calories',
        '✓ Good source of fiber',
        '✓ Contains vegetables and peanuts',
        '⚠️ Watch portion size as it\'s easy to overeat',
        'Nutritious evening snack option'
      ],
    ),
    'kotkoti': NutritionInfo(
      foodName: 'Kotkoti',
      calories: 405,
      protein: 7.2,
      carbs: 48.0,
      fat: 21.0,
      fiber: 1.8,
      servingSize: '100g',
      region: 'Traditional Bengali sweet from Murshidabad and Dhaka',
      howToMake: 'Made from khoya (dried milk), sugar, and ghee. Mixture is cooked until thick, shaped into round balls, and garnished with nuts or coconut.',
      healthTips: [
        '⚠️ Very high in calories and fat',
        '⚠️ High sugar content',
        'Contains some calcium from milk',
        'Consume sparingly as a festive treat',
        'Not suitable for weight loss diets'
      ],
    ),
    'morog polao': NutritionInfo(
      foodName: 'Morog Polao',
      calories: 215,
      protein: 12.5,
      carbs: 28.0,
      fat: 6.5,
      fiber: 1.2,
      servingSize: '100g',
      region: 'Wedding and festive dish, popular in Dhaka and Old Bengal regions',
      howToMake: 'Basmati rice cooked with chicken, ghee, yogurt, onions, and aromatic spices (cinnamon, cardamom, bay leaves, cloves). Chicken is first marinated and then layered with rice.',
      healthTips: [
        '✓ Balanced meal with protein and carbs',
        '✓ Aromatic spices aid digestion',
        '⚠️ Moderate fat due to ghee',
        'Control portion size',
        'Good source of energy for special occasions'
      ],
    ),
    'mutton leg roast': NutritionInfo(
      foodName: 'Mutton Leg Roast',
      calories: 340,
      protein: 26.0,
      carbs: 8.5,
      fat: 23.0,
      fiber: 1.5,
      servingSize: '100g',
      region: 'Special occasion dish in Dhaka and urban areas',
      howToMake: 'Mutton leg marinated with yogurt, spices, and herbs, then slow-roasted or pressure-cooked. Finished with fried onions, boiled eggs, and potatoes in a rich gravy.',
      healthTips: [
        '⚠️ High in calories and saturated fat',
        '✓ Excellent protein source',
        '✓ Rich in iron and zinc',
        'Consume in small portions',
        'Remove visible fat before eating'
      ],
    ),
    'paratha': NutritionInfo(
      foodName: 'Paratha',
      calories: 320,
      protein: 6.8,
      carbs: 42.0,
      fat: 14.0,
      fiber: 2.2,
      servingSize: '100g',
      region: 'Popular breakfast item across Bangladesh',
      howToMake: 'Wheat flour dough layered with oil or ghee, rolled thin, and cooked on a griddle until golden and flaky. Can be plain or stuffed with vegetables, eggs, or meat.',
      healthTips: [
        '⚠️ High in calories and fat',
        '✓ Provides energy for the day',
        'Whole wheat version is healthier',
        'Pair with vegetables for balanced nutrition',
        'Control oil quantity during cooking'
      ],
    ),
    'pera sondesh': NutritionInfo(
      foodName: 'Pera Sondesh',
      calories: 365,
      protein: 8.5,
      carbs: 55.0,
      fat: 12.0,
      fiber: 0.3,
      servingSize: '100g',
      region: 'Originated in West Bengal, popular in Dhaka and across Bangladesh',
      howToMake: 'Chhana (cottage cheese) kneaded with sugar and cooked until thick. Shaped into small round sweets and garnished with nuts or cardamom.',
      healthTips: [
        '⚠️ High in sugar and calories',
        '✓ Contains protein from milk',
        '✓ Source of calcium',
        'Consume in moderation',
        'Better than deep-fried sweets'
      ],
    ),
    'peyaju': NutritionInfo(
      foodName: 'Peyaju',
      calories: 285,
      protein: 6.2,
      carbs: 35.0,
      fat: 13.0,
      fiber: 3.5,
      servingSize: '100g',
      region: 'Popular iftar item during Ramadan, common across Bangladesh',
      howToMake: 'Sliced onions mixed with lentils (dal), rice flour, spices, and green chilies, formed into fritters and deep-fried until crispy.',
      healthTips: [
        '⚠️ Deep-fried, high in calories',
        '✓ Contains onions with antioxidants',
        '✓ Lentils provide protein',
        'Drain excess oil before eating',
        'Good energy source for breaking fast'
      ],
    ),
    'pizza': NutritionInfo(
      foodName: 'Pizza',
      calories: 285,
      protein: 12.0,
      carbs: 36.0,
      fat: 10.0,
      fiber: 2.3,
      servingSize: '100g',
      region: 'Urban fast food centers, popular in Dhaka and Chittagong',
      howToMake: 'Dough base topped with tomato sauce, cheese, and various toppings (vegetables, chicken, beef), baked in an oven until cheese melts and crust is crispy.',
      healthTips: [
        '⚠️ High in calories and sodium',
        '✓ Contains calcium from cheese',
        'Choose thin crust and more vegetables',
        'Limit cheese and processed meats',
        'Consume occasionally'
      ],
    ),
    'puli pitha': NutritionInfo(
      foodName: 'Puli Pitha',
      calories: 265,
      protein: 5.8,
      carbs: 45.0,
      fat: 7.5,
      fiber: 2.1,
      servingSize: '100g',
      region: 'Traditional winter dessert across rural and urban Bangladesh',
      howToMake: 'Rice flour dough shaped into dumplings, filled with sweet coconut and jaggery mixture, then steamed or boiled in sweetened milk.',
      healthTips: [
        '✓ Steamed, not fried - healthier option',
        '✓ Contains coconut with healthy fats',
        '⚠️ High in sugar from jaggery',
        'Traditional winter comfort food',
        'Good source of quick energy'
      ],
    ),
    'rice': NutritionInfo(
      foodName: 'Rice',
      calories: 130,
      protein: 2.7,
      carbs: 28.0,
      fat: 0.3,
      fiber: 0.4,
      servingSize: '100g',
      region: 'Staple food across entire Bangladesh',
      howToMake: 'Rice grains washed and boiled in water until soft. Can be cooked plain or with salt. Brown rice is also becoming popular.',
      healthTips: [
        '✓ Primary energy source',
        '✓ Gluten-free grain',
        '✓ Easy to digest',
        'Choose brown rice for more fiber',
        'Control portion size for weight management',
        'Pair with dal and vegetables for balanced meal'
      ],
    ),
    'roshmalai': NutritionInfo(
      foodName: 'Roshmalai',
      calories: 340,
      protein: 7.5,
      carbs: 48.0,
      fat: 14.0,
      fiber: 0.2,
      servingSize: '100g',
      region: 'Comilla is famous for authentic Roshmalai',
      howToMake: 'Chhana (cottage cheese) shaped into flat discs, boiled in sugar syrup, then soaked in sweetened, cardamom-flavored condensed milk. Garnished with pistachios.',
      healthTips: [
        '⚠️ Very high in sugar and calories',
        '✓ Contains protein and calcium from milk',
        '⚠️ High in saturated fat',
        'Consume as an occasional dessert',
        'Not suitable for diabetics'
      ],
    ),
    'rupchanda fry': NutritionInfo(
      foodName: 'Rupchanda Fry',
      calories: 245,
      protein: 22.0,
      carbs: 8.5,
      fat: 14.0,
      fiber: 0.8,
      servingSize: '100g',
      region: 'Popular in coastal regions and urban restaurants',
      howToMake: 'Pomfret fish marinated with turmeric, chili powder, salt, and lemon juice, coated with flour or semolina, and shallow or deep-fried until golden and crispy.',
      healthTips: [
        '✓ Excellent source of protein',
        '✓ Rich in omega-3 fatty acids',
        '✓ Contains vitamin D and selenium',
        '⚠️ Frying increases calorie content',
        'Choose shallow frying over deep frying'
      ],
    ),
    'shami kabab': NutritionInfo(
      foodName: 'Shami Kabab',
      calories: 255,
      protein: 18.5,
      carbs: 12.0,
      fat: 15.0,
      fiber: 2.5,
      servingSize: '100g',
      region: 'Mughlai dish popular in Dhaka, especially Old Dhaka',
      howToMake: 'Minced meat (beef or mutton) cooked with chana dal, onions, ginger, garlic, and spices until soft. Mashed, shaped into patties, and shallow-fried.',
      healthTips: [
        '✓ High protein content',
        '✓ Contains dal providing fiber',
        '⚠️ Moderate to high fat content',
        'Good source of iron and zinc',
        'Choose lean meat to reduce fat'
      ],
    ),
    'shawarma': NutritionInfo(
      foodName: 'Shawarma',
      calories: 265,
      protein: 16.5,
      carbs: 22.0,
      fat: 12.0,
      fiber: 2.8,
      servingSize: '100g',
      region: 'Popular street and fast food in Dhaka and Chittagong',
      howToMake: 'Marinated chicken or beef grilled on a vertical rotisserie, thinly sliced, and wrapped in flatbread with vegetables, pickles, and garlic sauce or tahini.',
      healthTips: [
        '✓ Good protein source',
        '✓ Contains vegetables',
        '⚠️ Sauces add extra calories',
        'Choose chicken over beef for less fat',
        'Request less sauce to reduce calories'
      ],
    ),
    'shorshe ilish': NutritionInfo(
      foodName: 'Shorshe Ilish',
      calories: 310,
      protein: 20.5,
      carbs: 4.5,
      fat: 24.0,
      fiber: 1.5,
      servingSize: '100g',
      region: 'National dish of Bangladesh, especially popular in rainy season',
      howToMake: 'Hilsa fish cooked in mustard paste gravy with green chilies, turmeric, and mustard oil. The mustard paste is the key ingredient giving the dish its signature flavor.',
      healthTips: [
        '✓ Extremely rich in omega-3 fatty acids',
        '✓ Excellent protein source',
        '✓ Mustard has anti-inflammatory properties',
        '✓ Good for heart health',
        '⚠️ High in fat (healthy fats)',
        'Contains small bones - eat carefully'
      ],
    ),
    'singara': NutritionInfo(
      foodName: 'Singara',
      calories: 262,
      protein: 5.5,
      carbs: 32.0,
      fat: 12.5,
      fiber: 3.2,
      servingSize: '100g',
      region: 'Popular snack across Bangladesh, especially as tea-time snack',
      howToMake: 'Triangular pastry filled with spiced potatoes, peas, onions, and sometimes minced meat. Deep-fried until golden and crispy.',
      healthTips: [
        '⚠️ Deep-fried, high in calories',
        '✓ Contains vegetables providing fiber',
        'Drain excess oil before eating',
        'Baked version is a healthier option',
        'Popular tea-time snack in moderation'
      ],
    ),
    'tea': NutritionInfo(
      foodName: 'Tea',
      calories: 35,
      protein: 0.5,
      carbs: 7.0,
      fat: 1.2,
      fiber: 0.0,
      servingSize: '100ml (with milk and sugar)',
      region: 'Most popular beverage across all regions of Bangladesh',
      howToMake: 'Black tea leaves boiled with water, milk, and sugar. Some add ginger, cardamom, or cinnamon for flavor. Sylhet region is famous for seven-layer tea.',
      healthTips: [
        '✓ Contains antioxidants from tea leaves',
        '✓ May boost metabolism',
        '⚠️ Excess sugar adds empty calories',
        'Reduce sugar for health benefits',
        'Green tea is a healthier alternative',
        'Limit to 2-3 cups daily'
      ],
    ),
    'tikka': NutritionInfo(
      foodName: 'Tikka',
      calories: 220,
      protein: 24.0,
      carbs: 6.5,
      fat: 11.0,
      fiber: 1.2,
      servingSize: '100g',
      region: 'Popular appetizer in restaurants across Bangladesh',
      howToMake: 'Chicken pieces marinated in yogurt, lemon juice, ginger-garlic paste, and spices (cumin, coriander, garam masala), then grilled or baked in a tandoor oven.',
      healthTips: [
        '✓ High protein, low carb option',
        '✓ Grilled/baked, not fried - healthier',
        '✓ Yogurt marinade aids digestion',
        '✓ Good for muscle building',
        'Excellent choice for weight management'
      ],
    ),
  };

  /// Get nutrition information for a food item
  /// Returns NutritionInfo if found, otherwise returns generic nutrition info
  NutritionInfo getNutritionInfo(String foodName) {
    // Normalize food name
    String normalizedName = foodName.toLowerCase().trim();

    // Try exact match first
    if (_nutritionDatabase.containsKey(normalizedName)) {
      return _nutritionDatabase[normalizedName]!;
    }

    // Try partial match
    for (var key in _nutritionDatabase.keys) {
      if (normalizedName.contains(key) || key.contains(normalizedName)) {
        return _nutritionDatabase[key]!;
      }
    }

    // Return generic info if not found
    return NutritionInfo(
      foodName: foodName,
      calories: 150,
      protein: 5.0,
      carbs: 20.0,
      fat: 5.0,
      fiber: 2.0,
      servingSize: '100g',
      region: 'Information not available',
      howToMake: 'Nutrition information for this food is not yet available in our database.',
      healthTips: [
        'Nutrition data not available',
        'Please consult a nutritionist for accurate information'
      ],
    );
  }

  /// Get health suggestions based on nutrition info
  /// Returns the pre-defined health tips from the nutrition database
  List<String> getHealthSuggestions(NutritionInfo nutrition) {
    // Return the health tips stored in the nutrition info
    if (nutrition.healthTips.isNotEmpty) {
      return nutrition.healthTips;
    }

    // Fallback to generic suggestions if no tips are available
    List<String> suggestions = [];

    if (nutrition.calories > 300) {
      suggestions.add('⚠️ High calorie food - consider portion control');
    } else if (nutrition.calories < 100) {
      suggestions.add('✓ Low calorie option - good for weight management');
    }

    if (nutrition.protein > 15) {
      suggestions.add('💪 High protein - great for muscle building');
    } else if (nutrition.protein < 5) {
      suggestions.add('Consider adding protein sources to this meal');
    }

    if (nutrition.fat > 15) {
      suggestions.add('⚠️ High fat content - consume in moderation');
    } else if (nutrition.fat < 5) {
      suggestions.add('✓ Low fat option');
    }

    if (nutrition.fiber > 3) {
      suggestions.add('✓ Good source of fiber - aids digestion');
    } else {
      suggestions.add('Consider adding vegetables for more fiber');
    }

    if (nutrition.carbs > 40) {
      suggestions.add('⚠️ High carbohydrate content');
    } else if (nutrition.carbs < 15) {
      suggestions.add('✓ Low carb option');
    }

    return suggestions;
  }
}
