import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 15',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 15: Динамическая замена цвета в Lottie:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: Lottie.asset('assets/animations/sample.json', repeat: true, width: 180, height: 180))),
    ),
  );
}
