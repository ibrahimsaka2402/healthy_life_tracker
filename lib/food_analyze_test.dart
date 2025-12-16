import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class FoodAnalyzeTest extends StatefulWidget {
  const FoodAnalyzeTest({super.key});

  @override
  State<FoodAnalyzeTest> createState() => _FoodAnalyzeTestState();
}

class _FoodAnalyzeTestState extends State<FoodAnalyzeTest> {
  bool loading = false;
  String? rawText;
  String? error;

  Future<void> takePhotoAndAnalyze() async {
    setState(() {
      loading = true;
      rawText = null;
      error = null;
    });

    try {
      final x = await ImagePicker().pickImage(source: ImageSource.camera);
      if (x == null) {
        setState(() => loading = false);
        return;
      }

      final uri = Uri.parse("http://10.0.2.2:5000/api/analyze_food");
      final req = http.MultipartRequest("POST", uri);
      req.files.add(await http.MultipartFile.fromPath("image", x.path));

      final res = await req.send();
      final body = await res.stream.bytesToString();

      if (res.statusCode != 200)
        throw Exception("HTTP ${res.statusCode}: $body");

      final json = jsonDecode(body) as Map<String, dynamic>;
      setState(() {
        rawText = json["rawText"]?.toString();
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() {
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
