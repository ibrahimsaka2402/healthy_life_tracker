import 'package:flutter/material.dart';
import '../data/workout_data.dart';
// Remote API calls are intentionally disabled — details come from the
// search result object passed into this screen.
// Video player removed — show GIF/image placeholder area instead.

class WorkoutItemScreen extends StatefulWidget {
  final ExerciseItem exercise;
  const WorkoutItemScreen({super.key, required this.exercise});

  @override
  State<WorkoutItemScreen> createState() => _WorkoutItemScreenState();
}

class _WorkoutItemScreenState extends State<WorkoutItemScreen> {
  bool _loading = false;
  final TextEditingController _repsController = TextEditingController();
  final TextEditingController _setsController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  // All detail data should be provided via the `ExerciseItem item` passed
  // from the search results. Do not perform additional network fetches here.

  // No network fetching in this screen. The caller must supply a fully
  // populated `ExerciseItem` (from the SEARCH response) when navigating here.

  // Legacy info helpers removed — unified push-up UI used instead.

  Widget _buildChips(List<String> items) => Wrap(
        spacing: 8,
        runSpacing: 6,
        children: items
            .map((t) => Chip(
                  label: Text(t, style: const TextStyle(fontSize: 12)),
                ))
            .toList(),
      );

  Widget _decoratedSection(
      {required String title,
      required IconData icon,
      required Widget child,
      Color? accent}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 14,
              offset: const Offset(0, 6)),
        ],
        border:
            Border.all(color: (accent ?? Colors.redAccent).withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (accent ?? Colors.redAccent).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accent ?? Colors.redAccent, size: 18),
              ),
              const SizedBox(width: 12),
              Text(title,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: accent ?? Colors.redAccent)),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  // Instruction step helper removed; Instructor card shows condensed steps.

  // _statPill removed — not used in current unified UI.

  Widget _compactStat(String label, String value, IconData icon,
      {Color? accent}) {
    final Color a = accent ?? Colors.redAccent;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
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
              Text(label,
                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          )
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, {Color? color}) {
    final bg = (color ?? Colors.blue).withOpacity(0.08);
    final accent = color ?? Colors.blue;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(value,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: accent)),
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
    // Use ExpansionTile per step so users can quickly scan steps and expand
    // the ones they want more detail for. Keeps UI compact and interactive.
    final Color accentColor = accent ?? Colors.redAccent;
    final titleColor = HSLColor.fromColor(accentColor)
        .withLightness((HSLColor.fromColor(accentColor).lightness * 0.7)
            .clamp(0.0, 1.0)
            .toDouble())
        .toColor();
    return Column(
      children: steps.asMap().entries.map((e) {
        final idx = e.key + 1;
        final text = e.value.trim();
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 4))
            ],
            border: Border.all(color: accentColor.withOpacity(0.12)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text('$idx',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w900)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Step $idx',
                        style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: titleColor)),
                    const SizedBox(height: 8),
                    Text(text, style: const TextStyle(height: 1.45)),
                  ],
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
    // If the passed exercise object is effectively empty, show a safe message
    if ((item.name.trim().isEmpty) &&
        (item.imageUrl.trim().isEmpty) &&
        (item.description.trim().isEmpty)) {
      return Scaffold(
        appBar: AppBar(title: const Text('Exercise')),
        body: const Center(child: Text('No exercise data available')),
      );
    }
    // Use the push-up UI layout for all exercises to standardize screens.
    final isPushUp = true;
    // All detail fields should come from the passed `item` (SEARCH result).
    final bodyPart = item.resolvedBodyPart;
    final equipment = item.resolvedEquipment;
    final instructions = item.resolvedInstructions;
    final gifUrl = item.resolvedGifUrl;

    // Use the resolved GIF/image URL for display. Videos are not used.
    String descriptionRaw = item.resolvedDescription;
    // Extract Keywords: ... line from description for local items and parse into chips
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
      appBar: AppBar(title: Text(item.name)),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // GIF / Demo image area (video player removed)
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _decoratedSection(
                    title: 'Demo',
                    icon: Icons.image_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.redAccent.withOpacity(0.12)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: SizedBox(
                              height: 260,
                              child: Image.network(
                                gifUrl ?? item.imageUrl,
                                fit: BoxFit.contain,
                                errorBuilder: (ctx, e, st) => Center(
                                    child: Text('No demo available',
                                        style:
                                            TextStyle(color: Colors.black54))),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.image, color: Colors.redAccent),
                            const SizedBox(width: 8),
                            Text('Demo GIF',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.redAccent)),
                          ],
                        )
                      ],
                    ),
                    accent: Colors.redAccent,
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
                      // swap: show Body Part and Equipment immediately under title
                      if (bodyPart.isNotEmpty || equipment.isNotEmpty)
                        Row(
                          children: [
                            if (bodyPart.isNotEmpty)
                              _compactStat('Body', bodyPart.toString(),
                                  Icons.accessibility_new,
                                  accent: Colors.redAccent),
                            const SizedBox(width: 10),
                            if (equipment.isNotEmpty)
                              _compactStat('Equipment', equipment.toString(),
                                  Icons.fitness_center,
                                  accent: Colors.redAccent),
                          ],
                        ),
                      const SizedBox(height: 12),

                      // --- Calorie estimator inputs & results (moved below Body/Equipment) ---
                      if (isPushUp) ...[
                        _decoratedSection(
                          title: 'Estimate Calories',
                          icon: Icons.local_fire_department_outlined,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _repsController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Reps',
                                      ),
                                      onChanged: (_) => setState(() {}),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextField(
                                      controller: _setsController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Sets',
                                      ),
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
                                        labelText:
                                            'Duration (minutes) — optional',
                                      ),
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
                                        labelText: 'Weight (kg) — optional',
                                      ),
                                      onChanged: (_) => setState(() {}),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Builder(builder: (_) {
                                // Determine minutes: use manual duration if provided
                                double minutes = 0;
                                final dText = _durationController.text.trim();
                                if (dText.isNotEmpty) {
                                  minutes = double.tryParse(dText) ?? 0.0;
                                } else {
                                  final reps = int.tryParse(
                                          _repsController.text.trim()) ??
                                      0;
                                  final sets = int.tryParse(
                                          _setsController.text.trim()) ??
                                      0;
                                  minutes = item.estimateMinutesFromRepsSets(
                                      reps: reps, sets: sets);
                                }

                                final weight = double.tryParse(
                                        _weightController.text.trim()) ??
                                    70.0;

                                final kcal = item.estimateCalories(
                                    weightKg: weight, minutes: minutes);

                                // prettier stat cards
                                return Row(
                                  children: [
                                    Expanded(
                                      child: _statCard(
                                          'Duration',
                                          minutes <= 0
                                              ? '0.0 min'
                                              : '${minutes.toStringAsFixed(2)} min',
                                          Icons.schedule,
                                          color: Colors.blue),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _statCard(
                                          'Est. kcal',
                                          '${kcal.toStringAsFixed(1)} kcal',
                                          Icons.local_fire_department,
                                          color: Colors.deepOrange),
                                    ),
                                  ],
                                );
                              })
                            ],
                          ),
                          accent: Colors.deepOrange,
                        ),
                        const SizedBox(height: 12),
                        _decoratedSection(
                          title: 'Description',
                          icon: Icons.info_outline,
                          child: Text(descriptionRaw.isEmpty
                              ? 'No description yet.'
                              : descriptionRaw),
                          accent: Colors.blue,
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Keywords: show parsed keywords from description when present
                      if (keywordsFromDesc.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: _decoratedSection(
                            title: 'Keywords',
                            icon: Icons.label_outline,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6.0),
                              child: _buildChips(keywordsFromDesc),
                            ),
                            accent: Colors.blue.shade300,
                          ),
                        ),
                      const SizedBox(height: 20),
                      // Tips and Variations: prefer remote fields, fallback to parsing instructions
                      Builder(builder: (_) {
                        // Prefer structured fields on the passed `item`.
                        final tips = <String>[];
                        final variations = <String>[];
                        if (item.tips.isNotEmpty) tips.addAll(item.tips);
                        if (item.variations.isNotEmpty)
                          variations.addAll(item.variations);

                        // As a safety fallback, still parse any TIP:/VARIATION: lines
                        // that might be embedded in older `item.instructions` entries.
                        if (tips.isEmpty || variations.isEmpty) {
                          final list = item.instructions;
                          for (final s in list) {
                            final st = s.toString();
                            if (st.startsWith('TIP:') || st.startsWith('TIP')) {
                              tips.add(st
                                  .replaceFirst(
                                      RegExp(r'^TIP:?', caseSensitive: false),
                                      '')
                                  .trim());
                            }
                            if (st.startsWith('VARIATION:') ||
                                st.startsWith('VARIATION')) {
                              variations.add(st
                                  .replaceFirst(
                                      RegExp(r'^VARIATION:?',
                                          caseSensitive: false),
                                      '')
                                  .trim());
                            }
                          }
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (tips.isNotEmpty) ...[
                              if (isPushUp)
                                _decoratedSection(
                                  title: 'Tips',
                                  icon: Icons.health_and_safety_outlined,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: tips.map((t) {
                                      return Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 8),
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.amber.withOpacity(0.08),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: Colors.amber
                                                  .withOpacity(0.12)),
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              decoration: BoxDecoration(
                                                color: Colors.amber.shade600,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: const Icon(
                                                Icons.lightbulb_outline,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                                child: Text(t,
                                                    style: const TextStyle(
                                                        height: 1.45))),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  accent: Colors.amber.shade600,
                                )
                            ],
                            // (Instructor moved to bottom of the page)
                            if (variations.isNotEmpty) ...[
                              _decoratedSection(
                                title: 'Variations',
                                icon: Icons.swap_horiz_outlined,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: variations.map((v) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 8),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                            colors: [
                                              Colors.pink.shade50,
                                              Colors.pink.shade100
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Colors.pink.shade100),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                                color: Colors.pinkAccent,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: const Icon(
                                              Icons.fitness_center,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                              child: Text(
                                            v,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          )),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                                accent: Colors.pinkAccent,
                              )
                            ],
                          ],
                        );
                      }),
                      // Instructions are shown via the Instructor card below.

                      // Instructor (bottom): show first 4 core movement steps for Push-Up
                      Builder(builder: (_) {
                        final movementSteps = <String>[];
                        if (instructions.isNotEmpty) {
                          for (final s in instructions) {
                            final str = s.toString();
                            final up = str.trim().toUpperCase();
                            if (up.startsWith('TIP') ||
                                up.startsWith('VARIATION')) continue;
                            movementSteps.add(str);
                            if (movementSteps.length >= 4) break;
                          }
                        }
                        if (movementSteps.isEmpty)
                          return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: _decoratedSection(
                            title: 'Instructor',
                            icon: Icons.school,
                            child: _instructorCard(movementSteps,
                                accent: Colors.green.shade600),
                            accent: Colors.green.shade600,
                          ),
                        );
                      }),
                    ],
                  ),
                )
              ],
            ),
          ),
          if (_loading)
            const Positioned.fill(
              child: ColoredBox(
                color: Color(0x88000000),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }
}
