import 'dart:io';
import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import '../services/nutrition_cache.dart';
import '../services/food_image_file_cache.dart';
import 'nutrition_item_screen.dart';

/// ===============================
/// CATEGORY LIST SCREEN (RESİMLİ)
/// ===============================
class NutritionCategoryScreen extends StatelessWidget {
  const NutritionCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FFF6),
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          'Nutrition Categories',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 24),
        itemCount: nutritionCategories.length,
        itemBuilder: (context, index) {
          final category = nutritionCategories[index];
          return GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    NutritionCategoryDetailScreen(category: category),
              ),
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(category.imageUrl),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.18),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  category.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(blurRadius: 8, color: Colors.black54),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ==================================
/// CATEGORY DETAIL SCREEN (GRID)
/// ==================================
class NutritionCategoryDetailScreen extends StatelessWidget {
  final NutritionCategory category;
  const NutritionCategoryDetailScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FFF6),
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: Text(
          category.name,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: category.items.length,
        itemBuilder: (context, index) {
          final item = category.items[index];

          return GestureDetector(
            onTap: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => NutritionItemScreen(item: item),
                ),
              );

              // Item ekranından dönünce cache güncellenmiş olabilir
              (context as Element).markNeedsBuild();
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  /// IMAGE
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Container(
                        color: Colors.white,
                        alignment: Alignment.center,

                        /// 🔑 BURASI ÖNEMLİ
                        /// placeholder yerine cache’ten local file gösterir
                        child: FutureBuilder<CachedNutritionEntry?>(
                          future: NutritionCache.read(item.id),
                          builder: (context, snapshot) {
                            final entry = snapshot.data;
                            final path =
                                (entry?.imageUrl ?? '').trim(); // local path

                            if (path.isNotEmpty &&
                                !FoodImageFileCache.isRemoteUrl(path) &&
                                File(path).existsSync()) {
                              return Image.file(
                                File(path),
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.image_not_supported),
                              );
                            }

                            // İlk giriş / cache yoksa
                            return const Icon(
                              Icons.image_not_supported,
                              size: 40,
                              color: Colors.black45,
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  /// NAME
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      item.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
