import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 21',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 21: Динамический размер шрифта для слабовидящих:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('00:59:01', style: TextStyle(fontSize: 32, fontFeatures: [FontFeature.tabularFigures()])))),
    ),
  );
}
