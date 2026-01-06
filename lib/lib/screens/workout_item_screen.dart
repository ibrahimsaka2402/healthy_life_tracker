import 'package:flutter/material.dart';
import '../data/workout_data.dart';
import '../widgets/local_cached_image.dart';
import '../widgets/exercise_video_player.dart';

class WorkoutItemScreen extends StatefulWidget {
  final ExerciseItem exercise;
  const WorkoutItemScreen({super.key, required this.exercise});

  @override
  State<WorkoutItemScreen> createState() => _WorkoutItemScreenState();
}

class _WorkoutItemScreenState extends State<WorkoutItemScreen> {
  final TextEditingController _repsController = TextEditingController();
  final TextEditingController _setsController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  @override
  void dispose() {
    _repsController.dispose();
    _setsController.dispose();
    _durationController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Widget _buildChips(List<String> items) => Wrap(
        spacing: 8,
        runSpacing: 6,
        children: items
            .map((t) => Chip(
                  label: Text(t, style: const TextStyle(fontSize: 12)),
                ))
            .toList(),
      );

  Widget _decoratedSection({
    required String title,
    required IconData icon,
    required Widget child,
    Color? accent,
  }) {
    final a = accent ?? const Color(0xFFFF5252);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: a.withOpacity(0.07),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: a.withOpacity(0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: a.withOpacity(0.12), shape: BoxShape.circle),
                child: Icon(icon, color: a, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: a,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _compactStat(String label, String value, IconData icon,
      {Color? accent}) {
    final a = accent ?? const Color(0xFFFF5252);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: a.withOpacity(0.18), width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: a, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 12, color: a)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          )
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, {Color? color}) {
    final accent = color ?? const Color(0xFFFF5252);
    final bg = accent.withOpacity(0.08);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.18), width: 1.2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12, color: accent)),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w900, color: accent),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 20),
          )
        ],
      ),
    );
  }

  Widget _instructorCard(List<String> steps, {Color? accent}) {
    return Column(
      children: steps.asMap().entries.map((e) {
        final idx = e.key + 1;
        final text = e.value.trim();
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Step $idx',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.exercise;

    if (item.name.trim().isEmpty &&
        item.imageUrl.trim().isEmpty &&
        item.description.trim().isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Exercise')),
        body: const Center(child: Text('No exercise data available')),
      );
    }

    final bodyPart = item.resolvedBodyPart;
    final equipment = item.resolvedEquipment;
    final instructions = item.resolvedInstructions;

    // ✅ GIF YOK. Video varsa video göster, yoksa image.
    final videoUrl = (item.videoUrl ?? '').trim();
    final imageUrl = (item.imageUrl).trim();

    String descriptionRaw = item.resolvedDescription;

    // Keywords parse
    List<String> keywordsFromDesc = [];
    final keywordsRegex = RegExp(r'Keywords:\s*(.*?)\s*(?:\n\n|\z)',
        dotAll: true, caseSensitive: false);
    final km = keywordsRegex.firstMatch(descriptionRaw);
    if (km != null) {
      final raw = km.group(1) ?? '';
      keywordsFromDesc = raw
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      descriptionRaw = descriptionRaw.replaceAll(km.group(0)!, '').trim();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFFF6F6),
      appBar: AppBar(
        title: Text(item.name),
        backgroundColor: const Color.fromARGB(255, 255, 82, 82),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),

            // ✅ DEMO: videoUrl varsa video oynat, yoksa image göster
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _decoratedSection(
                title: 'Workout Video',
                icon: Icons.play_circle_outline,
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
                      height: 260,
                      child: Builder(
                        builder: (_) {
                          if (videoUrl.isNotEmpty) {
                            return ExerciseVideo(url: videoUrl);
                          }
                          if (imageUrl.isNotEmpty) {
                            return LocalCachedImage(
                              url: imageUrl,
                              fit: BoxFit.contain,
                              errorWidget: const Center(
                                child: Text('No demo available',
                                    style: TextStyle(color: Colors.black54)),
                              ),
                            );
                          }
                          return const Center(
                            child: Text('No demo available',
                                style: TextStyle(color: Colors.black54)),
                          );
                        },
                      ),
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
                  Text(item.name,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  if (bodyPart.isNotEmpty || equipment.isNotEmpty)
                    Row(
                      children: [
                        if (bodyPart.isNotEmpty)
                          _compactStat('Body', bodyPart.toString(),
                              Icons.accessibility_new,
                              accent: const Color(0xFFFF5252)),
                        const SizedBox(width: 10),
                        if (equipment.isNotEmpty)
                          _compactStat('Equipment', equipment.toString(),
                              Icons.fitness_center,
                              accent: const Color(0xFFFF5252)),
                      ],
                    ),
                  const SizedBox(height: 12),
                  _decoratedSection(
                    title: 'Estimate Calories',
                    icon: Icons.local_fire_department_outlined,
                    accent: const Color(0xFFFF5252),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _repsController,
                                keyboardType: TextInputType.number,
                                decoration:
                                    const InputDecoration(labelText: 'Reps'),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _setsController,
                                keyboardType: TextInputType.number,
                                decoration:
                                    const InputDecoration(labelText: 'Sets'),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _durationController,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                decoration: const InputDecoration(
                                    labelText: 'Duration (minutes) — optional'),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _weightController,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                decoration: const InputDecoration(
                                    labelText: 'Weight (kg) — optional'),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Builder(builder: (_) {
                          double minutes = 0;
                          final dText = _durationController.text.trim();
                          if (dText.isNotEmpty) {
                            minutes = double.tryParse(dText) ?? 0.0;
                          } else {
                            final reps =
                                int.tryParse(_repsController.text.trim()) ?? 0;
                            final sets =
                                int.tryParse(_setsController.text.trim()) ?? 0;
                            minutes = item.estimateMinutesFromRepsSets(
                                reps: reps, sets: sets);
                          }

                          final weight =
                              double.tryParse(_weightController.text.trim()) ??
                                  70.0;
                          final kcal = item.estimateCalories(
                              weightKg: weight, minutes: minutes);

                          return Row(
                            children: [
                              Expanded(
                                child: _statCard(
                                  'Duration',
                                  minutes <= 0
                                      ? '0.0 min'
                                      : '${minutes.toStringAsFixed(2)} min',
                                  Icons.schedule,
                                  color: const Color(0xFFFF5252),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _statCard(
                                  'Est. kcal',
                                  '${kcal.toStringAsFixed(1)} kcal',
                                  Icons.local_fire_department,
                                  color: const Color(0xFFFF5252),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _decoratedSection(
                    title: 'Description',
                    icon: Icons.insert_drive_file_outlined,
                    accent: const Color(0xFFFF5252),
                    child: Text(descriptionRaw.isEmpty
                        ? 'No description yet.'
                        : descriptionRaw),
                  ),
                  if (keywordsFromDesc.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _decoratedSection(
                      title: 'Keywords',
                      icon: Icons.label_outline,
                      accent: const Color(0xFFFF5252),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: _buildChips(keywordsFromDesc),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  if (item.tips.isNotEmpty) ...[
                    _decoratedSection(
                      title: 'Tips',
                      icon: Icons.lightbulb_outline,
                      accent: const Color(0xFFFF5252),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: item.tips
                            .map((t) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Text('• $t',
                                      style: const TextStyle(height: 1.4)),
                                ))
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (item.variations.isNotEmpty) ...[
                    _decoratedSection(
                      title: 'Variations',
                      icon: Icons.swap_horiz_outlined,
                      accent: const Color(0xFFFF5252),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: item.variations
                            .map((v) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Text('• $v',
                                      style: const TextStyle(height: 1.4)),
                                ))
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Builder(builder: (_) {
                    final steps = <String>[];
                    for (final s in instructions) {
                      final st = s.trim();
                      if (st.isEmpty) continue;
                      steps.add(st);
                      if (steps.length >= 4) break;
                    }
                    if (steps.isEmpty) return const SizedBox.shrink();
                    return _decoratedSection(
                      title: 'Instructor',
                      icon: Icons.school,
                      accent: const Color(0xFFFF5252),
                      child: _instructorCard(steps,
                          accent: const Color(0xFFFF5252)),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
