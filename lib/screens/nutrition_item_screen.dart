import 'dart:io';

import 'package:flutter/material.dart';

import '../data/nutrition_data.dart';
import '../services/spoonacular_service.dart';
import '../services/nutrition_cache.dart';
import '../services/food_image_file_cache.dart';

class NutritionItemScreen extends StatefulWidget {
  final FoodItem item;
  const NutritionItemScreen({super.key, required this.item});

  @override
  State<NutritionItemScreen> createState() => _NutritionItemScreenState();
}

class _NutritionItemScreenState extends State<NutritionItemScreen> {
  late FoodItem uiItem;
  bool loading = false;
  String? errorText;

  static const String _placeholder =
      'https://via.placeholder.com/300x200.png?text=Food';

  @override
  void initState() {
    super.initState();
    uiItem = widget.item;
    _loadFromApiOrCache();
  }

  Future<void> _loadFromApiOrCache() async {
    setState(() {
      loading = true;
      errorText = null;
    });

    // ✅ 0) CACHE OKU (varsa API çağırma)
    final cached = await NutritionCache.read(uiItem.id);
    if (cached != null) {
      uiItem = uiItem.copyWith(
        nutrients: uiItem.nutrients.copyWith(
          caloriesKcal: cached.caloriesKcal,
          proteinG: cached.proteinG,
          carbsG: cached.carbsG,
          fatG: cached.fatG,
        ),
        // cache’ten gelen imageUrl artık "local file path"
        imageUrl:
            cached.imageUrl.isNotEmpty ? cached.imageUrl : uiItem.imageUrl,
      );

      setState(() {
        loading = false;
      });
      return;
    }

    // ✅ 1) CACHE YOKSA API ÇAĞIR
    try {
      final service = SpoonacularService.fromEnv();

      // Nutrition (100g baz)
      final parseJson = await service.parseNutrition("100g ${uiItem.name}");
      final newNutrients =
          SpoonacularService.nutrientsFromParseResponse(parseJson);

      uiItem = uiItem.copyWith(nutrients: newNutrients);

      // 1.1) Görsel: placeholder ise Spoonacular’dan image bul
      String remoteImageUrl = '';
      if (uiItem.imageUrl == _placeholder || uiItem.imageUrl.isEmpty) {
        final results = await service.searchIngredient(uiItem.name);
        if (results.isNotEmpty &&
            results[0] is Map &&
            results[0]['image'] != null) {
          final imageName = results[0]['image'] as String;
          remoteImageUrl = service.ingredientImageUrl(imageName);
        }
      }

      // 1.2) Bulduysan indir → local path al
      String localPath = '';
      if (remoteImageUrl.isNotEmpty) {
        final p = await FoodImageFileCache.downloadToLocalFile(
          foodId: uiItem.id,
          remoteUrl: remoteImageUrl,
        );
        if (p != null) localPath = p;
      }

      // 1.3) UI item’a local path bas (hemen gözüksün)
      if (localPath.isNotEmpty) {
        uiItem = uiItem.copyWith(imageUrl: localPath);
      }

      // ✅ 2) CACHE’E YAZ (bir dahaki girişte API yok)
      await NutritionCache.write(
        uiItem.id,
        CachedNutritionEntry(
          caloriesKcal: uiItem.nutrients.caloriesKcal,
          proteinG: uiItem.nutrients.proteinG,
          carbsG: uiItem.nutrients.carbsG,
          fatG: uiItem.nutrients.fatG,
          imageUrl: localPath, // ✅ artık URL değil PATH
          savedAtMs: DateTime.now().millisecondsSinceEpoch,
        ),
      );

      setState(() {});
    } catch (e) {
      final msg = e.toString();
      setState(() {
        errorText = msg.contains("429")
            ? "Spoonacular limitine takıldık (429). Biraz sonra tekrar dene."
            : msg;
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> _forceRefresh() async {
    await NutritionCache.clearOne(uiItem.id);
    await _loadFromApiOrCache();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(uiItem.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _forceRefresh,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _sectionCard(
                title: 'Food Image',
                icon: Icons.fastfood,
                accent: Colors.redAccent,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: Colors.redAccent.withOpacity(0.12)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SizedBox(
                      height: 220,
                      child: _buildFoodImage(),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    uiItem.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _macroCard('Kcal',
                          uiItem.nutrients.caloriesKcal.toStringAsFixed(0)),
                      _macroCard('Protein',
                          uiItem.nutrients.proteinG.toStringAsFixed(1)),
                      _macroCard(
                          'Fat', uiItem.nutrients.fatG.toStringAsFixed(1)),
                      _macroCard(
                          'Carbs', uiItem.nutrients.carbsG.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (loading) const Center(child: CircularProgressIndicator()),
                  if (errorText != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Error: $errorText',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  _sectionCard(
                    title: 'Description',
                    icon: Icons.description_outlined,
                    child: Text(
                      uiItem.description.isEmpty
                          ? 'No description available.'
                          : uiItem.description,
                      style: const TextStyle(height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _sectionCard(
                    title: 'Benefits',
                    icon: Icons.favorite_outline,
                    child: Text(
                      uiItem.benefits.isEmpty
                          ? 'No benefits listed.'
                          : uiItem.benefits,
                      style: const TextStyle(height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _sectionCard(
                    title: 'Tips',
                    icon: Icons.lightbulb_outline,
                    child: Text(
                      uiItem.tips.isEmpty ? 'No tips available.' : uiItem.tips,
                      style: const TextStyle(height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _sectionCard(
                    title: 'Common Dishes',
                    icon: Icons.restaurant_menu,
                    child: uiItem.commonDishes.isNotEmpty
                        ? Wrap(
                            spacing: 8,
                            children: uiItem.commonDishes
                                .map((dish) => _tag(dish))
                                .toList(),
                          )
                        : const Text('No common dishes listed.'),
                  ),
                  const SizedBox(height: 12),
                  _sectionCard(
                    title: 'Warnings',
                    icon: Icons.warning_amber_outlined,
                    child: Text(
                      uiItem.warnings.isEmpty
                          ? 'No warnings.'
                          : uiItem.warnings,
                      style: const TextStyle(height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodImage() {
    final s = uiItem.imageUrl.trim();

    if (s.isEmpty || s == _placeholder) {
      return const Center(
        child:
            Text('No image available', style: TextStyle(color: Colors.black54)),
      );
    }

    // ✅ cache’ten gelen path ise file göster
    if (!FoodImageFileCache.isRemoteUrl(s)) {
      return Image.file(
        File(s),
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Center(
          child: Text('No image available',
              style: TextStyle(color: Colors.black54)),
        ),
      );
    }

    // (normalde artık pek kullanılmayacak ama fallback)
    return Image.network(
      s,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child:
            Text('No image available', style: TextStyle(color: Colors.black54)),
      ),
    );
  }

  Widget _tag(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.red[50],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
              color: Colors.redAccent, fontWeight: FontWeight.w500),
        ),
      );

  Widget _macroCard(String label, String value) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.redAccent, width: 1),
        ),
        child: Column(
          children: [
            Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(label,
                style: const TextStyle(fontSize: 12, color: Colors.redAccent)),
          ],
        ),
      );

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
    Color? accent,
  }) {
    final Color accentColor = accent ?? Colors.redAccent;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accentColor, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
