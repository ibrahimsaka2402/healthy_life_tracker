import 'package:flutter/material.dart';

class ExerciseVideoPlayer extends StatelessWidget {
  final String? url;
  final double height;

  const ExerciseVideoPlayer({Key? key, this.url, this.height = 220})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      height: height,
      color: Colors.black12,
      alignment: Alignment.center,
      child: Image.network(
        url!,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image),
      ),
    );
  }
}
