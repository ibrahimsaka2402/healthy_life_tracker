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
    // rawText içinde "Dish Name:" satırı varsa onu çek
    final lines = raw.split('\n');

    for (final ln in lines) {
      final cleaned = ln.trim().replaceAll('*', '').trim();
      if (cleaned.toLowerCase().startsWith('dish name:')) {
        final name = cleaned.substring('dish name:'.length).trim();
        if (name.isNotEmpty) return name;
      }
    }

    // bazen "Dish:" yazabiliyor diye fallback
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
    });

    try {
      final x = await ImagePicker().pickImage(source: ImageSource.camera);
      if (x == null) {
        safeSetState(() => loading = false);
        return;
      }

      // ✅ XFile -> File
      final file = File(x.path);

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
        carbs: (parsed?["carbsG"] as num?)?.toDouble() ?? 0, // ✅ eksikse 0
        fat: (parsed?["fatG"] as num?)?.toDouble() ?? 0,
      );

      final service = DailyProgressService();
      final flow = MealAnalyzeFlow(service);

      await flow.handle(
        imageFile: File(x.path),
        geminiResult: geminiResult,
        analysisText: raw, // ✅ rawText değil
      );

      if (!mounted) return;

      safeSetState(() {
        rawText = raw;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Saved to Daily Progress (base64)")),
      );
    } catch (e) {
      safeSetState(() {
        error = e.toString();
      });
    } finally {
      safeSetState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food Analyze Test")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: loading ? null : takePhotoAndAnalyze,
              child: Text(loading ? "Analyzing..." : "Take Photo & Analyze"),
            ),
            const SizedBox(height: 12),
            if (error != null)
              Text(error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Text(rawText ?? "No result yet."),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
