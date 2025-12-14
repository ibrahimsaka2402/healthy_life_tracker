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
  final int? fdcId;
  final FoodNutrients nutrients;

  const FoodItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description = '',
    this.fdcId,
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

final nutritionCategories = <NutritionCategory>[
  NutritionCategory(
    id: 'meat',
    emoji: '🥩',
    name: 'Meat & Poultry',
    items: <FoodItem>[
      FoodItem(id: 'beef', name: 'Beef', imageUrl: _placeholder, fdcId: 170567),
      FoodItem(id: 'lamb', name: 'Lamb', imageUrl: _placeholder, fdcId: 170569),
      FoodItem(
          id: 'chicken',
          name: 'Chicken',
          imageUrl: _placeholder,
          fdcId: 171711),
      FoodItem(
          id: 'turkey', name: 'Turkey', imageUrl: _placeholder, fdcId: 171706),
      FoodItem(id: 'duck', name: 'Duck', imageUrl: _placeholder, fdcId: 171712),
      FoodItem(
          id: 'processed_meat',
          name: 'Processed meat',
          imageUrl: _placeholder,
          fdcId: 170837),
    ],
  ),
  NutritionCategory(
    id: 'fish',
    emoji: '🐟',
    name: 'Fish & Seafood',
    items: <FoodItem>[
      FoodItem(
          id: 'salmon', name: 'Salmon', imageUrl: _placeholder, fdcId: 150531),
      FoodItem(id: 'tuna', name: 'Tuna', imageUrl: _placeholder, fdcId: 150223),
      FoodItem(id: 'cod', name: 'Cod', imageUrl: _placeholder, fdcId: 150663),
      FoodItem(
          id: 'shrimp', name: 'Shrimp', imageUrl: _placeholder, fdcId: 152185),
      FoodItem(id: 'crab', name: 'Crab', imageUrl: _placeholder, fdcId: 152190),
      FoodItem(
          id: 'mussels',
          name: 'Mussels',
          imageUrl: _placeholder,
          fdcId: 152229),
    ],
  ),
  NutritionCategory(
    id: 'dairy',
    emoji: '🥚',
    name: 'Dairy & Eggs',
    items: <FoodItem>[
      FoodItem(id: 'milk', name: 'Milk', imageUrl: _placeholder, fdcId: 1095),
      FoodItem(
          id: 'yogurt', name: 'Yogurt', imageUrl: _placeholder, fdcId: 1053),
      FoodItem(
          id: 'cheese', name: 'Cheese', imageUrl: _placeholder, fdcId: 1042),
      FoodItem(
          id: 'butter', name: 'Butter', imageUrl: _placeholder, fdcId: 121),
      FoodItem(id: 'cream', name: 'Cream', imageUrl: _placeholder, fdcId: 112),
      FoodItem(id: 'eggs', name: 'Eggs', imageUrl: _placeholder, fdcId: 1123),
    ],
  ),
  NutritionCategory(
    id: 'vegetables',
    emoji: '🥦',
    name: 'Vegetables',
    items: <FoodItem>[
      FoodItem(
          id: 'spinach', name: 'Spinach', imageUrl: _placeholder, fdcId: 11457),
      FoodItem(
          id: 'broccoli',
          name: 'Broccoli',
          imageUrl: _placeholder,
          fdcId: 11090),
      FoodItem(
          id: 'carrot', name: 'Carrot', imageUrl: _placeholder, fdcId: 11124),
      FoodItem(
          id: 'potato', name: 'Potato', imageUrl: _placeholder, fdcId: 11362),
      FoodItem(
          id: 'tomato', name: 'Tomato', imageUrl: _placeholder, fdcId: 11529),
      FoodItem(
          id: 'cucumber',
          name: 'Cucumber',
          imageUrl: _placeholder,
          fdcId: 11252),
      FoodItem(
          id: 'bell_pepper',
          name: 'Bell Pepper',
          imageUrl: _placeholder,
          fdcId: 11821),
      FoodItem(
          id: 'onion', name: 'Onion', imageUrl: _placeholder, fdcId: 11282),
      FoodItem(
          id: 'garlic', name: 'Garlic', imageUrl: _placeholder, fdcId: 11215),
    ],
  ),
  NutritionCategory(
    id: 'fruits',
    emoji: '🍎',
    name: 'Fruits',
    items: <FoodItem>[
      FoodItem(id: 'apple', name: 'Apple', imageUrl: _placeholder, fdcId: 9003),
      FoodItem(
          id: 'banana', name: 'Banana', imageUrl: _placeholder, fdcId: 9040),
      FoodItem(
          id: 'orange', name: 'Orange', imageUrl: _placeholder, fdcId: 9202),
      FoodItem(
          id: 'strawberry',
          name: 'Strawberry',
          imageUrl: _placeholder,
          fdcId: 9302),
      FoodItem(
          id: 'blueberry',
          name: 'Blueberry',
          imageUrl: _placeholder,
          fdcId: 9254),
      FoodItem(id: 'grape', name: 'Grape', imageUrl: _placeholder, fdcId: 9176),
      FoodItem(
          id: 'pineapple',
          name: 'Pineapple',
          imageUrl: _placeholder,
          fdcId: 9440),
      FoodItem(id: 'mango', name: 'Mango', imageUrl: _placeholder, fdcId: 9170),
    ],
  ),
  NutritionCategory(
    id: 'grains',
    emoji: '🌾',
    name: 'Grains & Cereals',
    items: <FoodItem>[
      FoodItem(id: 'rice', name: 'Rice', imageUrl: _placeholder, fdcId: 20077),
      FoodItem(
          id: 'pasta', name: 'Pasta', imageUrl: _placeholder, fdcId: 20420),
      FoodItem(
          id: 'bread', name: 'Bread', imageUrl: _placeholder, fdcId: 18064),
      FoodItem(id: 'oats', name: 'Oats', imageUrl: _placeholder, fdcId: 20047),
      FoodItem(id: 'corn', name: 'Corn', imageUrl: _placeholder, fdcId: 20055),
      FoodItem(
          id: 'quinoa', name: 'Quinoa', imageUrl: _placeholder, fdcId: 20084),
      FoodItem(
          id: 'buckwheat',
          name: 'Buckwheat',
          imageUrl: _placeholder,
          fdcId: 20078),
    ],
  ),
  NutritionCategory(
    id: 'legumes',
    emoji: '🫘',
    name: 'Legumes',
    items: <FoodItem>[
      FoodItem(
          id: 'lentils', name: 'Lentils', imageUrl: _placeholder, fdcId: 16057),
      FoodItem(
          id: 'chickpeas',
          name: 'Chickpeas',
          imageUrl: _placeholder,
          fdcId: 16058),
      FoodItem(
          id: 'beans', name: 'Beans', imageUrl: _placeholder, fdcId: 16001),
      FoodItem(id: 'peas', name: 'Peas', imageUrl: _placeholder, fdcId: 11333),
      FoodItem(
          id: 'kidney_beans',
          name: 'Kidney Beans',
          imageUrl: _placeholder,
          fdcId: 16063),
    ],
  ),
  NutritionCategory(
    id: 'nuts',
    emoji: '🥜',
    name: 'Nuts & Seeds',
    items: <FoodItem>[
      FoodItem(
          id: 'almonds', name: 'Almonds', imageUrl: _placeholder, fdcId: 12061),
      FoodItem(
          id: 'walnuts', name: 'Walnuts', imageUrl: _placeholder, fdcId: 12155),
      FoodItem(
          id: 'peanuts', name: 'Peanuts', imageUrl: _placeholder, fdcId: 16087),
      FoodItem(
          id: 'cashews', name: 'Cashews', imageUrl: _placeholder, fdcId: 12083),
      FoodItem(
          id: 'hazelnuts',
          name: 'Hazelnuts',
          imageUrl: _placeholder,
          fdcId: 12132),
      FoodItem(
          id: 'chia_seeds',
          name: 'Chia Seeds',
          imageUrl: _placeholder,
          fdcId: 20052),
      FoodItem(
          id: 'flax_seeds',
          name: 'Flax Seeds',
          imageUrl: _placeholder,
          fdcId: 12220),
    ],
  ),
  NutritionCategory(
    id: 'fats',
    emoji: '🧈',
    name: 'Fats & Oils',
    items: <FoodItem>[
      FoodItem(
          id: 'olive_oil',
          name: 'Olive Oil',
          imageUrl: _placeholder,
          fdcId: 4053),
      FoodItem(
          id: 'sunflower_oil',
          name: 'Sunflower Oil',
          imageUrl: _placeholder,
          fdcId: 4055),
      FoodItem(
          id: 'butter', name: 'Butter', imageUrl: _placeholder, fdcId: 121),
      FoodItem(
          id: 'margarine',
          name: 'Margarine',
          imageUrl: _placeholder,
          fdcId: 4600),
      FoodItem(
          id: 'avocado_oil',
          name: 'Avocado Oil',
          imageUrl: _placeholder,
          fdcId: 4058),
    ],
  ),
  NutritionCategory(
    id: 'sweets',
    emoji: '🍫',
    name: 'Snacks & Sweets',
    items: <FoodItem>[
      FoodItem(
          id: 'chocolate',
          name: 'Chocolate',
          imageUrl: _placeholder,
          fdcId: 19081),
      FoodItem(
          id: 'cookies', name: 'Cookies', imageUrl: _placeholder, fdcId: 18155),
      FoodItem(id: 'cake', name: 'Cake', imageUrl: _placeholder, fdcId: 18558),
      FoodItem(
          id: 'ice_cream',
          name: 'Ice Cream',
          imageUrl: _placeholder,
          fdcId: 19009),
      FoodItem(
          id: 'chips', name: 'Chips', imageUrl: _placeholder, fdcId: 19032),
    ],
  ),
  NutritionCategory(
    id: 'beverages',
    emoji: '🥤',
    name: 'Beverages',
    items: <FoodItem>[
      FoodItem(
          id: 'water', name: 'Water', imageUrl: _placeholder, fdcId: 14412),
      FoodItem(id: 'tea', name: 'Tea', imageUrl: _placeholder, fdcId: 11119),
      FoodItem(
          id: 'coffee', name: 'Coffee', imageUrl: _placeholder, fdcId: 14209),
      FoodItem(id: 'juice', name: 'Juice', imageUrl: _placeholder, fdcId: 9206),
      FoodItem(
          id: 'soft_drinks',
          name: 'Soft Drinks',
          imageUrl: _placeholder,
          fdcId: 14200),
      FoodItem(
          id: 'protein_shake',
          name: 'Protein Shake',
          imageUrl: _placeholder,
          fdcId: 173944),
    ],
  ),
];
