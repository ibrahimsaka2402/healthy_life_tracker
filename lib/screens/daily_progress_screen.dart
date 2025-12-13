import 'package:flutter/material.dart';

class DailyProgressScreen extends StatelessWidget {
  const DailyProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Progress')),
      body: const Center(child: Text('Daily Progress (empty)')),
    );
  }
}
