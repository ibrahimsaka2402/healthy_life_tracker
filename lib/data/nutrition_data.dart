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
}

class FoodItem {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  final FoodNutrients nutrients;

  const FoodItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description = '',
    this.nutrients = const FoodNutrients(),
  });
}

class NutritionCategory {
  final String id;
  final String emoji;
  final String name;
  final List<FoodItem> items;

  const NutritionCategory(
      {required this.id,
      required this.emoji,
      required this.name,
      required this.items});
}

const _placeholder = 'https://via.placeholder.com/300x200.png?text=Food';

const nutritionCategories = <NutritionCategory>[
  NutritionCategory(
    id: 'meat',
    emoji: '🥩',
    name: 'Meat & Poultry',
    items: <FoodItem>[
      FoodItem(id: 'beef', name: 'Beef', imageUrl: _placeholder),
      FoodItem(id: 'lamb', name: 'Lamb', imageUrl: _placeholder),
      FoodItem(id: 'chicken', name: 'Chicken', imageUrl: _placeholder),
      FoodItem(id: 'turkey', name: 'Turkey', imageUrl: _placeholder),
      FoodItem(id: 'duck', name: 'Duck', imageUrl: _placeholder),
      FoodItem(
          id: 'processed_meat', name: 'Processed meat', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'fish',
    emoji: '🐟',
    name: 'Fish & Seafood',
    items: <FoodItem>[
      FoodItem(id: 'salmon', name: 'Salmon', imageUrl: _placeholder),
      FoodItem(id: 'tuna', name: 'Tuna', imageUrl: _placeholder),
      FoodItem(id: 'cod', name: 'Cod', imageUrl: _placeholder),
      FoodItem(id: 'shrimp', name: 'Shrimp', imageUrl: _placeholder),
      FoodItem(id: 'crab', name: 'Crab', imageUrl: _placeholder),
      FoodItem(id: 'mussels', name: 'Mussels', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'dairy',
    emoji: '🥚',
    name: 'Dairy & Eggs',
    items: <FoodItem>[
      FoodItem(id: 'milk', name: 'Milk', imageUrl: _placeholder),
      FoodItem(id: 'yogurt', name: 'Yogurt', imageUrl: _placeholder),
      FoodItem(id: 'cheese', name: 'Cheese', imageUrl: _placeholder),
      FoodItem(id: 'butter', name: 'Butter', imageUrl: _placeholder),
      FoodItem(id: 'cream', name: 'Cream', imageUrl: _placeholder),
      FoodItem(id: 'eggs', name: 'Eggs', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'vegetables',
    emoji: '🥦',
    name: 'Vegetables',
    items: <FoodItem>[
      FoodItem(id: 'spinach', name: 'Spinach', imageUrl: _placeholder),
      FoodItem(id: 'broccoli', name: 'Broccoli', imageUrl: _placeholder),
      FoodItem(id: 'carrot', name: 'Carrot', imageUrl: _placeholder),
      FoodItem(id: 'potato', name: 'Potato', imageUrl: _placeholder),
      FoodItem(id: 'tomato', name: 'Tomato', imageUrl: _placeholder),
      FoodItem(id: 'cucumber', name: 'Cucumber', imageUrl: _placeholder),
      FoodItem(id: 'bell_pepper', name: 'Bell Pepper', imageUrl: _placeholder),
      FoodItem(id: 'onion', name: 'Onion', imageUrl: _placeholder),
      FoodItem(id: 'garlic', name: 'Garlic', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'fruits',
    emoji: '🍎',
    name: 'Fruits',
    items: <FoodItem>[
      FoodItem(id: 'apple', name: 'Apple', imageUrl: _placeholder),
      FoodItem(id: 'banana', name: 'Banana', imageUrl: _placeholder),
      FoodItem(id: 'orange', name: 'Orange', imageUrl: _placeholder),
      FoodItem(id: 'strawberry', name: 'Strawberry', imageUrl: _placeholder),
      FoodItem(id: 'blueberry', name: 'Blueberry', imageUrl: _placeholder),
      FoodItem(id: 'grape', name: 'Grape', imageUrl: _placeholder),
      FoodItem(id: 'pineapple', name: 'Pineapple', imageUrl: _placeholder),
      FoodItem(id: 'mango', name: 'Mango', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'grains',
    emoji: '🌾',
    name: 'Grains & Cereals',
    items: <FoodItem>[
      FoodItem(id: 'rice', name: 'Rice', imageUrl: _placeholder),
      FoodItem(id: 'pasta', name: 'Pasta', imageUrl: _placeholder),
      FoodItem(id: 'bread', name: 'Bread', imageUrl: _placeholder),
      FoodItem(id: 'oats', name: 'Oats', imageUrl: _placeholder),
      FoodItem(id: 'corn', name: 'Corn', imageUrl: _placeholder),
      FoodItem(id: 'quinoa', name: 'Quinoa', imageUrl: _placeholder),
      FoodItem(id: 'buckwheat', name: 'Buckwheat', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'legumes',
    emoji: '🫘',
    name: 'Legumes',
    items: <FoodItem>[
      FoodItem(id: 'lentils', name: 'Lentils', imageUrl: _placeholder),
      FoodItem(id: 'chickpeas', name: 'Chickpeas', imageUrl: _placeholder),
      FoodItem(id: 'beans', name: 'Beans', imageUrl: _placeholder),
      FoodItem(id: 'peas', name: 'Peas', imageUrl: _placeholder),
      FoodItem(
          id: 'kidney_beans', name: 'Kidney Beans', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'nuts',
    emoji: '🥜',
    name: 'Nuts & Seeds',
    items: <FoodItem>[
      FoodItem(id: 'almonds', name: 'Almonds', imageUrl: _placeholder),
      FoodItem(id: 'walnuts', name: 'Walnuts', imageUrl: _placeholder),
      FoodItem(id: 'peanuts', name: 'Peanuts', imageUrl: _placeholder),
      FoodItem(id: 'cashews', name: 'Cashews', imageUrl: _placeholder),
      FoodItem(id: 'hazelnuts', name: 'Hazelnuts', imageUrl: _placeholder),
      FoodItem(id: 'chia_seeds', name: 'Chia Seeds', imageUrl: _placeholder),
      FoodItem(id: 'flax_seeds', name: 'Flax Seeds', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'fats',
    emoji: '🧈',
    name: 'Fats & Oils',
    items: <FoodItem>[
      FoodItem(id: 'olive_oil', name: 'Olive Oil', imageUrl: _placeholder),
      FoodItem(
          id: 'sunflower_oil', name: 'Sunflower Oil', imageUrl: _placeholder),
      FoodItem(id: 'butter', name: 'Butter', imageUrl: _placeholder),
      FoodItem(id: 'margarine', name: 'Margarine', imageUrl: _placeholder),
      FoodItem(id: 'avocado_oil', name: 'Avocado Oil', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'sweets',
    emoji: '🍫',
    name: 'Snacks & Sweets',
    items: <FoodItem>[
      FoodItem(id: 'chocolate', name: 'Chocolate', imageUrl: _placeholder),
      FoodItem(id: 'cookies', name: 'Cookies', imageUrl: _placeholder),
      FoodItem(id: 'cake', name: 'Cake', imageUrl: _placeholder),
      FoodItem(id: 'ice_cream', name: 'Ice Cream', imageUrl: _placeholder),
      FoodItem(id: 'chips', name: 'Chips', imageUrl: _placeholder),
    ],
  ),
  NutritionCategory(
    id: 'beverages',
    emoji: '🥤',
    name: 'Beverages',
    items: <FoodItem>[
      FoodItem(id: 'water', name: 'Water', imageUrl: _placeholder),
      FoodItem(id: 'tea', name: 'Tea', imageUrl: _placeholder),
      FoodItem(id: 'coffee', name: 'Coffee', imageUrl: _placeholder),
      FoodItem(id: 'juice', name: 'Juice', imageUrl: _placeholder),
      FoodItem(id: 'soft_drinks', name: 'Soft Drinks', imageUrl: _placeholder),
      FoodItem(
          id: 'protein_shake', name: 'Protein Shake', imageUrl: _placeholder),
    ],
  ),
];
