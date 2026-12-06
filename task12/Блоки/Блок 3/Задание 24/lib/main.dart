import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 24',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 24: Собственный пак иконок компании:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('00:59:01', style: TextStyle(fontSize: 32, fontFeatures: [FontFeature.tabularFigures()])))),
    ),
  );
}
