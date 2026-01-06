import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../models/gemini_meal_result.dart';
import '../services/daily_progress_service.dart';
import '../flows/meal_analyze_flow.dart';

class FoodAnalyzeTest extends StatefulWidget {
  const FoodAnalyzeTest({super.key});

  @override
  State<FoodAnalyzeTest> createState() => _FoodAnalyzeTestState();
}

class _FoodAnalyzeTestState extends State<FoodAnalyzeTest> {
  bool loading = false;
  String? rawText;
  String? error;

  File? _imageFile;
  GeminiMealResult? _result;

  void safeSetState(VoidCallback fn) {
    if (!mounted) return;
    setState(fn);
  }

  double _pickCalories(Map<String, dynamic>? p) {
    if (p == null) return 0;
    final range = p["kcalRange"];
    if (range is List && range.length >= 2) {
      final a = (range[0] as num).toDouble();
      final b = (range[1] as num).toDouble();
      return (a + b) / 2.0;
    }
    return 0;
  }

  String _extractDishName(String raw) {
    final lines = raw.split('\n');

    for (final ln in lines) {
      final cleaned = ln.trim().replaceAll('*', '').trim();
      if (cleaned.toLowerCase().startsWith('dish name:')) {
        final name = cleaned.substring('dish name:'.length).trim();
        if (name.isNotEmpty) return name;
      }
    }
    for (final ln in lines) {
      final cleaned = ln.trim().replaceAll('*', '').trim();
      if (cleaned.toLowerCase().startsWith('dish:')) {
        final name = cleaned.substring('dish:'.length).trim();
        if (name.isNotEmpty) return name;
      }
    }
    return 'Meal';
  }

  Future<void> takePhotoAndAnalyze() async {
    safeSetState(() {
      loading = true;
      rawText = null;
      error = null;
      _result = null;
      _imageFile = null;
    });

    try {
      final x = await ImagePicker().pickImage(source: ImageSource.camera);
      if (x == null) {
        safeSetState(() => loading = false);
        return;
      }

      final file = File(x.path);
      safeSetState(() {
        _imageFile = file;
      });

      final uri = Uri.parse("http://10.0.2.2:5000/api/analyze_food");
      final req = http.MultipartRequest("POST", uri);
      req.files.add(await http.MultipartFile.fromPath("image", file.path));

      final res = await req.send();
      final body = await res.stream.bytesToString();

      if (res.statusCode != 200) {
        throw Exception("HTTP ${res.statusCode}: $body");
      }

      final json = jsonDecode(body) as Map<String, dynamic>;
      final raw = (json["rawText"] ?? "").toString();
      final parsed = json["parsed"] as Map<String, dynamic>?;

      final dishName = _extractDishName(raw);

      final geminiResult = GeminiMealResult(
        foodName: dishName,
        calories: _pickCalories(parsed),
        protein: (parsed?["proteinG"] as num?)?.toDouble() ?? 0,
        carbs: (parsed?["carbsG"] as num?)?.toDouble() ?? 0,
        fat: (parsed?["fatG"] as num?)?.toDouble() ?? 0,
      );

      final service = DailyProgressService();
      final flow = MealAnalyzeFlow(service);

      // ✅ senin mevcut kayıt mantığın aynen
      await flow.handle(
        imageFile: file,
        geminiResult: geminiResult,
        analysisText: raw,
      );

      safeSetState(() {
        rawText = raw;
        _result = geminiResult;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Saved to Food History")),
        );
      }
    } catch (e) {
      safeSetState(() {
        error = e.toString();
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Error: ${e.toString()}")),
        );
      }
    } finally {
      safeSetState(() {
        loading = false;
      });
    }
  }

  String _fmtNum(double? v, {int frac = 0, String empty = '-'}) {
    if (v == null) return empty;
    return v.toStringAsFixed(frac);
  }

  Widget _softCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            offset: Offset(0, 4),
            color: Color(0x12000000),
          ),
        ],
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: child,
    );
  }

  Widget _statTile({
    required String title,
    required String value,
    required String unit,
    required IconData icon,
  }) {
    return _softCard(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // icon üstte ortada değil, düzgün dursun
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: const Color(0xFF1976D2), size: 20),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$value $unit',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = _result;

    // güvenli değerler
    final mealName =
        (r?.foodName.trim().isNotEmpty == true) ? r!.foodName : 'No meal yet';
    final kcal = _fmtNum(r?.calories, frac: 0);
    final protein = _fmtNum(r?.protein, frac: 0);
    final carbs = _fmtNum(r?.carbs, frac: 0);
    final fat = _fmtNum(r?.fat, frac: 0);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB), // account screen vibe
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Food Analyze',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      // ✅ overflow fix: üst içerik scroll + altta sabit buton
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ✅ Image + name card
                    _softCard(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: AspectRatio(
                                aspectRatio: 16 / 9,
                                child: Container(
                                  color: Colors.black.withOpacity(0.04),
                                  child: _imageFile == null
                                      ? Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: const [
                                              Icon(Icons.image_outlined,
                                                  size: 42,
                                                  color: Colors.black38),
                                              SizedBox(height: 8),
                                              Text(
                                                'No photo yet',
                                                style: TextStyle(
                                                    color: Colors.black45,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                            ],
                                          ),
                                        )
                                      : Image.file(
                                          _imageFile!,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              mealName,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ✅ Stats grid
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 1.25,
                      children: [
                        _statTile(
                          title: 'Kcal',
                          value: kcal,
                          unit: 'kcal',
                          icon: Icons.local_fire_department_rounded,
                        ),
                        _statTile(
                          title: 'Protein',
                          value: protein,
                          unit: 'g',
                          icon: Icons.fitness_center_rounded,
                        ),
                        _statTile(
                          title: 'Carbs',
                          value: carbs,
                          unit: 'g',
                          icon: Icons.grain_rounded,
                        ),
                        _statTile(
                          title: 'Fat',
                          value: fat,
                          unit: 'g',
                          icon: Icons.opacity_rounded,
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // ✅ Gemini Comment (overflow kesin çözüm: sabit yükseklik + içi scroll)
                    _softCard(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Gemini Comment',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 10),

                            // ✅ burada overflow bitiyor
                            SizedBox(
                              height: 150, // sabit alan -> asla taşmaz
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  color: Colors.black.withOpacity(0.03),
                                  padding: const EdgeInsets.all(12),
                                  child: Scrollbar(
                                    child: SingleChildScrollView(
                                      physics: const BouncingScrollPhysics(),
                                      child: Text(
                                        error != null
                                            ? 'Error: $error'
                                            : (rawText?.trim().isNotEmpty ==
                                                    true
                                                ? rawText!.trim()
                                                : 'No analysis yet. Tap the button below to take a photo and analyze.'),
                                        style: TextStyle(
                                          height: 1.45,
                                          fontSize: 14.2,
                                          color: Colors.black.withOpacity(0.70),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // ✅ alt sabit buton (account screen gibi)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: loading ? null : takePhotoAndAnalyze,
                  icon: loading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.camera_alt_rounded),
                  label:
                      Text(loading ? 'Analyzing...' : 'Take Photo & Analyze'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1976D2),
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
