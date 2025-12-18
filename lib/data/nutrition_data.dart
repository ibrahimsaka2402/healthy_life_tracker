class FoodNutrients {
  final double caloriesKcal;
  final double proteinG;
  final double carbsG;
  final double fatG;

  const FoodNutrients({
    this.caloriesKcal = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
  });

  FoodNutrients copyWith({
    double? caloriesKcal,
    double? proteinG,
    double? carbsG,
    double? fatG,
  }) {
    return FoodNutrients(
      caloriesKcal: caloriesKcal ?? this.caloriesKcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
    );
  }
}

class FoodItem {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  final FoodNutrients nutrients;

  // ✅ Extra info (offline, UI-friendly)
  final String benefits; // health / fitness benefit summary
  final String tips; // cooking/storage tips
  final List<String> commonDishes; // where commonly used
  final String warnings; // allergies, moderation notes

  const FoodItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description = '',
    this.nutrients = const FoodNutrients(),
    this.benefits = '',
    this.tips = '',
    this.commonDishes = const [],
    this.warnings = '',
  });

  FoodItem copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? description,
    FoodNutrients? nutrients,
    String? benefits,
    String? tips,
    List<String>? commonDishes,
    String? warnings,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      nutrients: nutrients ?? this.nutrients,
      benefits: benefits ?? this.benefits,
      tips: tips ?? this.tips,
      commonDishes: commonDishes ?? this.commonDishes,
      warnings: warnings ?? this.warnings,
    );
  }
}

class NutritionCategory {
  final String id;
  final String emoji;
  final String name;
  final List<FoodItem> items;

  const NutritionCategory({
    required this.id,
    required this.emoji,
    required this.name,
    required this.items,
  });
}

const _placeholder = 'https://via.placeholder.com/300x200.png?text=Food';

const nutritionCategories = <NutritionCategory>[
  // =========================
  // Meat & Poultry
  // =========================
  NutritionCategory(
    id: 'meat',
    emoji: '🥩',
    name: 'Meat & Poultry',
    items: <FoodItem>[
      FoodItem(
        id: 'beef',
        name: 'Beef',
        imageUrl: _placeholder,
        description: 'Rich, savory red meat used in many cuisines.',
        benefits: 'High in protein and iron; supports muscle and energy.',
        tips: 'Choose lean cuts for lower fat; rest steak after cooking.',
        commonDishes: ['Steak', 'Burger', 'Beef Stew', 'Kebab'],
        warnings: 'High saturated fat in some cuts; limit processed forms.',
      ),
      FoodItem(
        id: 'lamb',
        name: 'Lamb',
        imageUrl: _placeholder,
        description: 'Aromatic red meat with a distinct flavor.',
        benefits: 'High-quality protein; provides B vitamins and zinc.',
        tips: 'Marinate with herbs/garlic; slow-cook for tenderness.',
        commonDishes: ['Roast Lamb', 'Lamb Kebab', 'Lamb Stew'],
        warnings: 'Can be fatty; choose lean parts if cutting calories.',
      ),
      FoodItem(
        id: 'chicken',
        name: 'Chicken',
        imageUrl: _placeholder,
        description: 'Lean white meat, very versatile.',
        benefits: 'Great lean protein for muscle repair and satiety.',
        tips: 'Bake/grill instead of frying; cook until fully done.',
        commonDishes: [
          'Grilled Chicken',
          'Chicken Soup',
          'Chicken Wrap',
          'Curry'
        ],
        warnings: 'Undercooked chicken may cause foodborne illness.',
      ),
      FoodItem(
        id: 'turkey',
        name: 'Turkey',
        imageUrl: _placeholder,
        description: 'Mild-tasting poultry, often lean.',
        benefits: 'Lean protein; good for meal prep and high-protein diets.',
        tips: 'Don’t overcook breast (dries fast); use spices for flavor.',
        commonDishes: ['Roast Turkey', 'Turkey Sandwich', 'Turkey Meatballs'],
        warnings: 'Deli turkey can be high in sodium.',
      ),
      FoodItem(
        id: 'duck',
        name: 'Duck',
        imageUrl: _placeholder,
        description: 'Richer poultry with higher fat content.',
        benefits: 'Energy-dense; flavorful option for occasional meals.',
        tips: 'Render fat slowly; pair with acidic sides (orange, vinegar).',
        commonDishes: ['Roast Duck', 'Duck Confit', 'Asian Duck Stir-fry'],
        warnings: 'Higher fat/calories than chicken; portion control helps.',
      ),
      FoodItem(
        id: 'processed_meat',
        name: 'Processed meat',
        imageUrl: _placeholder,
        description: 'Sausage, salami, hot dog, deli meats.',
        benefits: 'Convenient protein source (but not ideal daily).',
        tips: 'Prefer low-sodium options; combine with veggies.',
        commonDishes: ['Sandwiches', 'Breakfast Plates', 'Pizza Toppings'],
        warnings: 'Often high in sodium/preservatives; limit intake.',
      ),
    ],
  ),

  // =========================
  // Fish & Seafood
  // =========================
  NutritionCategory(
    id: 'fish',
    emoji: '🐟',
    name: 'Fish & Seafood',
    items: <FoodItem>[
      FoodItem(
        id: 'salmon',
        name: 'Salmon',
        imageUrl: _placeholder,
        description: 'Fatty fish with a rich taste.',
        benefits: 'Omega-3 fats support heart/brain; great protein.',
        tips: 'Bake or pan-sear; don’t overcook to keep it moist.',
        commonDishes: ['Grilled Salmon', 'Salmon Bowl', 'Salmon Salad'],
        warnings: 'Some fish may contain mercury; vary fish choices.',
      ),
      FoodItem(
        id: 'tuna',
        name: 'Tuna',
        imageUrl: _placeholder,
        description: 'High-protein fish, fresh or canned.',
        benefits: 'Lean protein; useful for quick meals.',
        tips: 'Choose tuna in water for fewer calories; add lemon/pepper.',
        commonDishes: ['Tuna Salad', 'Sandwich', 'Pasta with Tuna'],
        warnings: 'Higher mercury in some tuna types; moderate intake.',
      ),
      FoodItem(
        id: 'cod',
        name: 'Cod',
        imageUrl: _placeholder,
        description: 'Mild white fish, low in fat.',
        benefits: 'Lean protein; lighter option for cutting.',
        tips: 'Bake with spices; pair with veggies and rice.',
        commonDishes: ['Baked Cod', 'Fish Tacos', 'Fish & Chips'],
        warnings: 'Frying increases calories; baking is better for diet.',
      ),
      FoodItem(
        id: 'shrimp',
        name: 'Shrimp',
        imageUrl: _placeholder,
        description: 'Quick-cooking seafood with mild sweetness.',
        benefits: 'High protein, low calorie; great for stir-fries.',
        tips: 'Cook briefly (turns pink); garlic + lemon works well.',
        commonDishes: ['Shrimp Pasta', 'Stir-fry', 'Seafood Rice'],
        warnings: 'Shellfish allergy risk; also watch added butter/oil.',
      ),
      FoodItem(
        id: 'crab',
        name: 'Crab',
        imageUrl: _placeholder,
        description: 'Delicate, slightly sweet seafood.',
        benefits: 'Lean protein; provides minerals like zinc.',
        tips: 'Use in salads; avoid heavy creamy sauces for lower calories.',
        commonDishes: ['Crab Salad', 'Sushi Rolls', 'Seafood Soup'],
        warnings: 'Shellfish allergy risk.',
      ),
      FoodItem(
        id: 'mussels',
        name: 'Mussels',
        imageUrl: _placeholder,
        description: 'Soft shellfish often steamed with herbs.',
        benefits: 'Good protein; provides B12 and minerals.',
        tips: 'Steam with garlic/herbs; discard any that don’t open.',
        commonDishes: ['Steamed Mussels', 'Pasta', 'Seafood Stew'],
        warnings: 'Shellfish allergy risk; ensure freshness.',
      ),
    ],
  ),

  // =========================
  // Dairy & Eggs
  // =========================
  NutritionCategory(
    id: 'dairy',
    emoji: '🥚',
    name: 'Dairy & Eggs',
    items: <FoodItem>[
      FoodItem(
        id: 'milk',
        name: 'Milk',
        imageUrl: _placeholder,
        description: 'Dairy drink used in many recipes.',
        benefits: 'Calcium and protein; supports bones and recovery.',
        tips: 'Low-fat milk reduces calories; use in oats/smoothies.',
        commonDishes: ['Cereal', 'Smoothies', 'Coffee', 'Baking'],
        warnings: 'Lactose intolerance possible.',
      ),
      FoodItem(
        id: 'yogurt',
        name: 'Yogurt',
        imageUrl: _placeholder,
        description: 'Creamy dairy, often fermented.',
        benefits: 'Protein + probiotics (if live cultures) for digestion.',
        tips: 'Choose plain yogurt; add fruit/honey yourself.',
        commonDishes: ['Breakfast Bowl', 'Sauces', 'Smoothies'],
        warnings: 'Flavored yogurt can be high sugar.',
      ),
      FoodItem(
        id: 'cheese',
        name: 'Cheese',
        imageUrl: _placeholder,
        description: 'Flavorful dairy product, many types.',
        benefits: 'Protein and calcium; adds satiety and taste.',
        tips: 'Use small portions; choose lower-fat varieties if needed.',
        commonDishes: ['Sandwich', 'Pasta', 'Salad', 'Pizza'],
        warnings: 'Can be high in salt/saturated fat.',
      ),
      FoodItem(
        id: 'butter',
        name: 'Butter',
        imageUrl: _placeholder,
        description: 'Fat-rich dairy used for flavor.',
        benefits: 'Adds taste and texture in cooking.',
        tips: 'Measure portions; use olive oil sometimes as alternative.',
        commonDishes: ['Baking', 'Sauces', 'Toast'],
        warnings: 'High in saturated fat; easy to overuse.',
      ),
      FoodItem(
        id: 'cream',
        name: 'Cream',
        imageUrl: _placeholder,
        description: 'Rich dairy used in sauces and desserts.',
        benefits: 'Adds richness; energy-dense.',
        tips: 'Use small amounts; try light cream for fewer calories.',
        commonDishes: ['Creamy Pasta', 'Desserts', 'Soups'],
        warnings: 'High calorie; not ideal for aggressive cutting.',
      ),
      FoodItem(
        id: 'eggs',
        name: 'Eggs',
        imageUrl: _placeholder,
        description: 'Classic protein food for breakfast and cooking.',
        benefits: 'Complete protein; supports muscle and satiety.',
        tips: 'Boil/scramble; add veggies for volume.',
        commonDishes: ['Omelet', 'Boiled Eggs', 'Baking'],
        warnings: 'Allergy possible; watch added oils.',
      ),
    ],
  ),

  // =========================
  // Vegetables
  // =========================
  NutritionCategory(
    id: 'vegetables',
    emoji: '🥦',
    name: 'Vegetables',
    items: <FoodItem>[
      FoodItem(
        id: 'spinach',
        name: 'Spinach',
        imageUrl: _placeholder,
        description: 'Leafy green, mild taste.',
        benefits: 'Micronutrient-dense; great for volume eating.',
        tips: 'Add to omelets and soups; wilts fast in a pan.',
        commonDishes: ['Salad', 'Omelet', 'Sauté', 'Soup'],
        warnings: 'Very high intake may affect some kidney stone prone people.',
      ),
      FoodItem(
        id: 'broccoli',
        name: 'Broccoli',
        imageUrl: _placeholder,
        description: 'Crunchy cruciferous vegetable.',
        benefits: 'High fiber and vitamin C; supports fullness.',
        tips: 'Light steam or roast; don’t overboil.',
        commonDishes: ['Roasted Broccoli', 'Stir-fry', 'Soup'],
        warnings: 'May cause gas in sensitive stomachs.',
      ),
      FoodItem(
        id: 'carrot',
        name: 'Carrot',
        imageUrl: _placeholder,
        description: 'Sweet crunchy root vegetable.',
        benefits: 'Beta-carotene and fiber; snack-friendly.',
        tips: 'Eat raw or roast; pairs well with yogurt dips.',
        commonDishes: ['Salad', 'Soup', 'Roasted Veg Mix'],
        warnings: 'Very large intake can discolor skin (harmless).',
      ),
      FoodItem(
        id: 'potato',
        name: 'Potato',
        imageUrl: _placeholder,
        description: 'Starchy staple, very versatile.',
        benefits: 'Good energy source; filling when boiled/baked.',
        tips: 'Boil/bake instead of frying; cool for resistant starch.',
        commonDishes: ['Mashed Potato', 'Baked Potato', 'Stew'],
        warnings: 'Fried forms are calorie dense.',
      ),
      FoodItem(
        id: 'tomato',
        name: 'Tomato',
        imageUrl: _placeholder,
        description: 'Juicy fruit used as a vegetable.',
        benefits: 'Hydrating and flavorful; adds volume to meals.',
        tips: 'Use fresh in salads; cook into sauces.',
        commonDishes: ['Salad', 'Pasta Sauce', 'Sandwich'],
        warnings: 'Acidic—may trigger reflux for some.',
      ),
      FoodItem(
        id: 'cucumber',
        name: 'Cucumber',
        imageUrl: _placeholder,
        description: 'Watery, refreshing vegetable.',
        benefits: 'Hydrating; low calorie snack.',
        tips: 'Best raw; add lemon/salt for taste.',
        commonDishes: ['Salad', 'Snack Plate', 'Tzatziki'],
        warnings: 'None major; wash well.',
      ),
      FoodItem(
        id: 'bell_pepper',
        name: 'Bell Pepper',
        imageUrl: _placeholder,
        description: 'Colorful crunchy vegetable.',
        benefits: 'Vitamin C rich; adds flavor without many calories.',
        tips: 'Great raw or sautéed; mix colors for variety.',
        commonDishes: ['Fajitas', 'Stir-fry', 'Salad'],
        warnings: 'Can cause mild stomach sensitivity in some.',
      ),
      FoodItem(
        id: 'onion',
        name: 'Onion',
        imageUrl: _placeholder,
        description: 'Aromatic base vegetable.',
        benefits: 'Adds huge flavor for minimal calories.',
        tips: 'Sauté slowly to caramelize; store in cool/dry place.',
        commonDishes: ['Soups', 'Stews', 'Sauces', 'Salads'],
        warnings: 'May irritate IBS-sensitive digestion.',
      ),
      FoodItem(
        id: 'garlic',
        name: 'Garlic',
        imageUrl: _placeholder,
        description: 'Strong aromatic seasoning.',
        benefits: 'Enhances flavor; helps reduce need for extra salt.',
        tips: 'Crush and wait 5–10 min before cooking for stronger taste.',
        commonDishes: ['Sauces', 'Marinades', 'Stir-fry'],
        warnings: 'Can cause heartburn for some.',
      ),
    ],
  ),

  // =========================
  // Fruits
  // =========================
  NutritionCategory(
    id: 'fruits',
    emoji: '🍎',
    name: 'Fruits',
    items: <FoodItem>[
      FoodItem(
        id: 'apple',
        name: 'Apple',
        imageUrl: _placeholder,
        description: 'Crunchy fruit, sweet-tart.',
        benefits: 'Fiber helps fullness; easy snack.',
        tips: 'Pair with yogurt or nuts for balanced snack.',
        commonDishes: ['Snack', 'Fruit Salad', 'Apple Pie'],
        warnings: 'Juice form loses fiber; whole fruit is better.',
      ),
      FoodItem(
        id: 'banana',
        name: 'Banana',
        imageUrl: _placeholder,
        description: 'Soft sweet fruit.',
        benefits: 'Quick energy; potassium supports performance.',
        tips: 'Great pre-workout; mix into oats or smoothies.',
        commonDishes: ['Smoothie', 'Oatmeal Topping', 'Banana Bread'],
        warnings: 'Portion control if tracking carbs strictly.',
      ),
      FoodItem(
        id: 'orange',
        name: 'Orange',
        imageUrl: _placeholder,
        description: 'Citrus fruit, juicy and fresh.',
        benefits: 'Vitamin C; refreshing low calorie snack.',
        tips: 'Eat whole for fiber; zest adds flavor to dishes.',
        commonDishes: ['Snack', 'Juice', 'Fruit Salad'],
        warnings: 'Acidic—may bother reflux.',
      ),
      FoodItem(
        id: 'strawberry',
        name: 'Strawberry',
        imageUrl: _placeholder,
        description: 'Sweet-tart berry.',
        benefits: 'Low calorie fruit; good for dessert cravings.',
        tips: 'Add to yogurt/oats; wash gently.',
        commonDishes: ['Yogurt Bowl', 'Smoothie', 'Desserts'],
        warnings: 'Allergy possible in some people.',
      ),
      FoodItem(
        id: 'blueberry',
        name: 'Blueberry',
        imageUrl: _placeholder,
        description: 'Small berry with mild sweetness.',
        benefits: 'Good for snacks; fits well in breakfast bowls.',
        tips: 'Frozen works great for smoothies.',
        commonDishes: ['Oats', 'Yogurt', 'Smoothies', 'Muffins'],
        warnings: 'Dried blueberries can be high sugar.',
      ),
      FoodItem(
        id: 'grape',
        name: 'Grape',
        imageUrl: _placeholder,
        description: 'Sweet bite-sized fruit.',
        benefits: 'Quick snack; easy to portion.',
        tips: 'Freeze grapes for a dessert-like snack.',
        commonDishes: ['Snack', 'Fruit Salad'],
        warnings: 'Easy to overeat; watch portions if cutting.',
      ),
      FoodItem(
        id: 'pineapple',
        name: 'Pineapple',
        imageUrl: _placeholder,
        description: 'Tropical sweet-acidic fruit.',
        benefits: 'Refreshing; pairs well with protein meals.',
        tips: 'Use in smoothies; grill slices for dessert.',
        commonDishes: ['Smoothie', 'Fruit Salad', 'Desserts'],
        warnings: 'Acidic; may irritate mouth if very ripe/large amounts.',
      ),
      FoodItem(
        id: 'mango',
        name: 'Mango',
        imageUrl: _placeholder,
        description: 'Sweet tropical fruit with soft texture.',
        benefits: 'Good carb source; tasty for smoothies and bowls.',
        tips: 'Use ripe mango for best flavor; cube and freeze.',
        commonDishes: ['Smoothie', 'Fruit Salad', 'Desserts'],
        warnings: 'High sugar compared to some fruits; portion control.',
      ),
    ],
  ),

  // =========================
  // Grains & Cereals
  // =========================
  NutritionCategory(
    id: 'grains',
    emoji: '🌾',
    name: 'Grains & Cereals',
    items: <FoodItem>[
      FoodItem(
        id: 'rice',
        name: 'Rice',
        imageUrl: _placeholder,
        description: 'Staple carbohydrate, many varieties.',
        benefits: 'Energy for workouts; easy to digest.',
        tips: 'Pair with lean protein + veggies for balanced meals.',
        commonDishes: ['Rice Bowl', 'Stir-fry', 'Pilaf'],
        warnings: 'Watch portions when cutting; choose whole grains sometimes.',
      ),
      FoodItem(
        id: 'pasta',
        name: 'Pasta',
        imageUrl: _placeholder,
        description: 'Popular carb base for sauces.',
        benefits: 'Good for carb-loading and quick energy.',
        tips: 'Use tomato-based sauces; add protein (chicken/tuna).',
        commonDishes: ['Spaghetti', 'Pasta Salad', 'Creamy Pasta'],
        warnings: 'Creamy sauces add lots of calories.',
      ),
      FoodItem(
        id: 'bread',
        name: 'Bread',
        imageUrl: _placeholder,
        description: 'Common staple for meals and snacks.',
        benefits: 'Convenient carbs; whole-grain adds more fiber.',
        tips: 'Prefer whole-grain; watch spreads (butter, mayo).',
        commonDishes: ['Sandwich', 'Toast', 'Breakfast'],
        warnings: 'Refined bread may spike hunger; portion control.',
      ),
      FoodItem(
        id: 'oats',
        name: 'Oats',
        imageUrl: _placeholder,
        description: 'Whole grain used for oatmeal.',
        benefits: 'High fiber; keeps you full longer.',
        tips: 'Add protein (yogurt/whey) + fruit.',
        commonDishes: ['Oatmeal', 'Overnight Oats', 'Baking'],
        warnings: 'Flavored oat packs can be high sugar.',
      ),
      FoodItem(
        id: 'corn',
        name: 'Corn',
        imageUrl: _placeholder,
        description: 'Sweet starchy grain/vegetable.',
        benefits: 'Carb source; adds taste and texture.',
        tips: 'Grill or boil; add to salads and bowls.',
        commonDishes: ['Corn Salad', 'Grilled Corn', 'Soup'],
        warnings: 'Butter-heavy corn increases calories.',
      ),
      FoodItem(
        id: 'quinoa',
        name: 'Quinoa',
        imageUrl: _placeholder,
        description: 'Grain-like seed, high in nutrients.',
        benefits: 'More protein than many grains; good for bowls.',
        tips: 'Rinse before cooking to reduce bitterness.',
        commonDishes: ['Quinoa Bowl', 'Salad', 'Meal Prep'],
        warnings: 'Calories still add up—measure portions.',
      ),
      FoodItem(
        id: 'buckwheat',
        name: 'Buckwheat',
        imageUrl: _placeholder,
        description: 'Gluten-free grain alternative.',
        benefits: 'Good carb base; often well tolerated.',
        tips: 'Use for porridge or noodles; pair with veggies.',
        commonDishes: ['Buckwheat Porridge', 'Soba Noodles'],
        warnings: 'Allergy is rare but possible.',
      ),
    ],
  ),

  // =========================
  // Legumes
  // =========================
  NutritionCategory(
    id: 'legumes',
    emoji: '🫘',
    name: 'Legumes',
    items: <FoodItem>[
      FoodItem(
        id: 'lentils',
        name: 'Lentils',
        imageUrl: _placeholder,
        description: 'Small legumes used in soups and stews.',
        benefits: 'High fiber and plant protein; very filling.',
        tips: 'Rinse well; cook with spices/onion for flavor.',
        commonDishes: ['Lentil Soup', 'Stew', 'Salad'],
        warnings: 'May cause gas; increase slowly if new to legumes.',
      ),
      FoodItem(
        id: 'chickpeas',
        name: 'Chickpeas',
        imageUrl: _placeholder,
        description: 'Firm legume, nutty taste.',
        benefits: 'Plant protein + fiber; good for meal prep.',
        tips: 'Use canned for quick meals; roast for crunchy snack.',
        commonDishes: ['Hummus', 'Curry', 'Salad'],
        warnings: 'May cause bloating in some.',
      ),
      FoodItem(
        id: 'beans',
        name: 'Beans',
        imageUrl: _placeholder,
        description: 'Hearty legumes used worldwide.',
        benefits: 'Fiber-rich; supports fullness and gut health.',
        tips: 'Soak dried beans; rinse canned beans to reduce sodium.',
        commonDishes: ['Chili', 'Bean Bowl', 'Soup'],
        warnings: 'High fiber—add gradually if sensitive stomach.',
      ),
      FoodItem(
        id: 'peas',
        name: 'Peas',
        imageUrl: _placeholder,
        description: 'Small green legumes, mildly sweet.',
        benefits: 'Adds fiber/protein to meals; easy side.',
        tips: 'Frozen peas are convenient and nutritious.',
        commonDishes: ['Side Dish', 'Soup', 'Rice Mix'],
        warnings: 'Usually well tolerated; watch butter/cream additions.',
      ),
      FoodItem(
        id: 'kidney_beans',
        name: 'Kidney Beans',
        imageUrl: _placeholder,
        description: 'Firm beans common in stews.',
        benefits: 'Very filling; good plant protein + fiber.',
        tips: 'Great with rice; rinse canned beans.',
        commonDishes: ['Chili', 'Salad', 'Stews'],
        warnings: 'Raw/undercooked dried kidney beans are toxic—cook properly.',
      ),
    ],
  ),

  // =========================
  // Nuts & Seeds
  // =========================
  NutritionCategory(
    id: 'nuts',
    emoji: '🥜',
    name: 'Nuts & Seeds',
    items: <FoodItem>[
      FoodItem(
        id: 'almonds',
        name: 'Almonds',
        imageUrl: _placeholder,
        description: 'Crunchy nut, mild flavor.',
        benefits: 'Healthy fats; helps satiety in small portions.',
        tips: 'Use as snack or topping; measure portions.',
        commonDishes: ['Snack', 'Oat Topping', 'Salad Topping'],
        warnings: 'High calories; allergy possible.',
      ),
      FoodItem(
        id: 'walnuts',
        name: 'Walnuts',
        imageUrl: _placeholder,
        description: 'Nut with rich taste.',
        benefits: 'Healthy fats; great texture in salads.',
        tips: 'Store in fridge to keep fresh.',
        commonDishes: ['Salad', 'Desserts', 'Snack'],
        warnings: 'High calories; allergy possible.',
      ),
      FoodItem(
        id: 'peanuts',
        name: 'Peanuts',
        imageUrl: _placeholder,
        description: 'Nut/legume used widely in snacks.',
        benefits: 'Good fats + protein; useful for calorie needs.',
        tips: 'Choose unsalted; peanut butter is convenient.',
        commonDishes: ['Snack', 'Peanut Butter', 'Sauces'],
        warnings: 'Common allergy; high calories.',
      ),
      FoodItem(
        id: 'cashews',
        name: 'Cashews',
        imageUrl: _placeholder,
        description: 'Creamy mild nut.',
        benefits: 'Adds healthy fats; good in stir-fries.',
        tips: 'Use small handful; great in sauces (blended).',
        commonDishes: ['Snack', 'Stir-fry', 'Vegan Cream Sauce'],
        warnings: 'High calories; allergy possible.',
      ),
      FoodItem(
        id: 'hazelnuts',
        name: 'Hazelnuts',
        imageUrl: _placeholder,
        description: 'Nut with strong aroma.',
        benefits: 'Healthy fats; often used in desserts.',
        tips: 'Toast for better flavor.',
        commonDishes: ['Desserts', 'Spreads', 'Snack'],
        warnings: 'Allergy possible; calorie dense.',
      ),
      FoodItem(
        id: 'chia_seeds',
        name: 'Chia Seeds',
        imageUrl: _placeholder,
        description: 'Tiny seeds that absorb liquid.',
        benefits: 'Fiber-rich; helps fullness and digestion.',
        tips: 'Soak for pudding; add to yogurt/smoothies.',
        commonDishes: ['Chia Pudding', 'Smoothies', 'Yogurt Bowl'],
        warnings: 'Drink water; too much may cause bloating.',
      ),
      FoodItem(
        id: 'flax_seeds',
        name: 'Flax Seeds',
        imageUrl: _placeholder,
        description: 'Small seeds, best ground.',
        benefits: 'Fiber and healthy fats; supports digestion.',
        tips: 'Use ground flax; add to oats or smoothies.',
        commonDishes: ['Oatmeal', 'Smoothies', 'Baking'],
        warnings: 'Increase gradually if not used to high fiber.',
      ),
    ],
  ),

  // =========================
  // Fats & Oils
  // =========================
  NutritionCategory(
    id: 'fats',
    emoji: '🧈',
    name: 'Fats & Oils',
    items: <FoodItem>[
      FoodItem(
        id: 'olive_oil',
        name: 'Olive Oil',
        imageUrl: _placeholder,
        description: 'Classic oil used in Mediterranean cooking.',
        benefits: 'Heart-friendly fat; improves taste with small amounts.',
        tips: 'Use for salads and low/medium heat cooking.',
        commonDishes: ['Salad Dressing', 'Roasted Veg', 'Pasta'],
        warnings: 'Very calorie dense—measure (1 tbsp adds a lot).',
      ),
      FoodItem(
        id: 'sunflower_oil',
        name: 'Sunflower Oil',
        imageUrl: _placeholder,
        description: 'Neutral cooking oil.',
        benefits: 'Good for cooking; neutral flavor.',
        tips: 'Use for frying carefully; avoid excessive reuse.',
        commonDishes: ['Frying', 'Cooking', 'Baking'],
        warnings: 'Still calorie dense—measure portions.',
      ),
      FoodItem(
        id: 'butter',
        name: 'Butter',
        imageUrl: _placeholder,
        description: 'Rich dairy fat used for flavor.',
        benefits: 'Enhances taste; useful in baking.',
        tips: 'Use small amount; combine with spices for flavor.',
        commonDishes: ['Toast', 'Baking', 'Sauces'],
        warnings: 'High saturated fat; easy to overeat calories.',
      ),
      FoodItem(
        id: 'margarine',
        name: 'Margarine',
        imageUrl: _placeholder,
        description: 'Butter alternative spread.',
        benefits: 'Convenient spread; varies by type.',
        tips: 'Prefer trans-fat-free options; use in moderation.',
        commonDishes: ['Toast', 'Baking'],
        warnings: 'Some types may be highly processed; check labels.',
      ),
      FoodItem(
        id: 'avocado_oil',
        name: 'Avocado Oil',
        imageUrl: _placeholder,
        description: 'Mild oil with high smoke point.',
        benefits: 'Great for higher-heat cooking; neutral taste.',
        tips: 'Use for grilling/roasting; also works in salads.',
        commonDishes: ['Roasted Veg', 'Stir-fry', 'Salad Dressing'],
        warnings: 'Calorie dense—measure portions.',
      ),
    ],
  ),

  // =========================
  // Snacks & Sweets
  // =========================
  NutritionCategory(
    id: 'sweets',
    emoji: '🍫',
    name: 'Snacks & Sweets',
    items: <FoodItem>[
      FoodItem(
        id: 'chocolate',
        name: 'Chocolate',
        imageUrl: _placeholder,
        description: 'Sweet treat; dark chocolate is less sweet.',
        benefits: 'Can satisfy cravings; small portions can fit a diet.',
        tips: 'Choose darker chocolate; keep portions small.',
        commonDishes: ['Desserts', 'Snack', 'Baking'],
        warnings: 'High calories/sugar; easy to overeat.',
      ),
      FoodItem(
        id: 'cookies',
        name: 'Cookies',
        imageUrl: _placeholder,
        description: 'Baked sweet snack.',
        benefits: 'Quick energy; good as occasional treat.',
        tips: 'Pair with tea/coffee; portion control.',
        commonDishes: ['Snack', 'Dessert'],
        warnings: 'High sugar and fat; not ideal daily.',
      ),
      FoodItem(
        id: 'cake',
        name: 'Cake',
        imageUrl: _placeholder,
        description: 'Sweet dessert often for celebrations.',
        benefits: 'Enjoyment food; fits occasionally.',
        tips: 'Smaller slice; balance with lighter meals.',
        commonDishes: ['Birthday Cake', 'Dessert'],
        warnings: 'Calorie dense; high sugar.',
      ),
      FoodItem(
        id: 'ice_cream',
        name: 'Ice Cream',
        imageUrl: _placeholder,
        description: 'Frozen sweet dessert.',
        benefits: 'Refreshes; good occasional treat.',
        tips: 'Choose smaller serving; consider lighter options.',
        commonDishes: ['Dessert', 'Milkshakes'],
        warnings: 'High sugar/fat; lactose intolerance possible.',
      ),
      FoodItem(
        id: 'chips',
        name: 'Chips',
        imageUrl: _placeholder,
        description: 'Crunchy salty snack.',
        benefits: 'Convenient snack (but low nutrition).',
        tips: 'Buy small packs; pair with yogurt or fruit.',
        commonDishes: ['Snack'],
        warnings: 'High salt and calories; easy to overeat.',
      ),
    ],
  ),

  // =========================
  // Beverages
  // =========================
  NutritionCategory(
    id: 'beverages',
    emoji: '🥤',
    name: 'Beverages',
    items: <FoodItem>[
      FoodItem(
        id: 'water',
        name: 'Water',
        imageUrl: _placeholder,
        description: 'Essential, zero-calorie hydration.',
        benefits: 'Supports performance, digestion, and recovery.',
        tips: 'Drink throughout the day; more during workouts.',
        commonDishes: ['Hydration'],
        warnings: 'None; but don’t overdo extreme amounts quickly.',
      ),
      FoodItem(
        id: 'tea',
        name: 'Tea',
        imageUrl: _placeholder,
        description: 'Hot or cold drink, many varieties.',
        benefits: 'Low calorie; can reduce cravings if unsweetened.',
        tips: 'Avoid too much sugar; try lemon or cinnamon.',
        commonDishes: ['Hot Tea', 'Iced Tea'],
        warnings: 'Caffeine in some teas; watch late-night intake.',
      ),
      FoodItem(
        id: 'coffee',
        name: 'Coffee',
        imageUrl: _placeholder,
        description: 'Caffeinated drink; calories depend on additions.',
        benefits: 'Can boost focus and workout performance.',
        tips: 'Keep it simple; milk/syrups add lots of calories.',
        commonDishes: ['Espresso', 'Latte', 'Iced Coffee'],
        warnings: 'Too much caffeine may cause anxiety/sleep issues.',
      ),
      FoodItem(
        id: 'juice',
        name: 'Juice',
        imageUrl: _placeholder,
        description: 'Fruit drink; often sweet.',
        benefits: 'Quick carbs; useful when energy is low.',
        tips: 'Prefer whole fruit; if juice, keep portion small.',
        commonDishes: ['Breakfast Drink'],
        warnings: 'High sugar; spikes calories quickly.',
      ),
      FoodItem(
        id: 'soft_drinks',
        name: 'Soft Drinks',
        imageUrl: _placeholder,
        description: 'Sugary beverages or diet sodas.',
        benefits: 'Taste/comfort (not nutritional).',
        tips: 'If cutting, choose zero-sugar versions.',
        commonDishes: ['Snack Drink'],
        warnings: 'Sugary sodas are high calorie; moderation recommended.',
      ),
      FoodItem(
        id: 'protein_shake',
        name: 'Protein Shake',
        imageUrl: _placeholder,
        description: 'Protein drink for convenient intake.',
        benefits: 'Helps reach protein goals; supports recovery.',
        tips: 'Mix with water/milk; add banana/oats if bulking.',
        commonDishes: ['Post-workout Shake', 'Meal Replacement (light)'],
        warnings: 'Some powders upset stomach; check added sugar.',
      ),
    ],
  ),
];
