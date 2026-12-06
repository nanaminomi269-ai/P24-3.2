import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 49',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 49: Пакетная конвертация векторных иконок в код:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('00:59:01', style: TextStyle(fontSize: 32, fontFeatures: [FontFeature.tabularFigures()])))),
    ),
  );
}
