import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 30',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 30: Интерактивный селектор шрифтов:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: StatefulBuilder(builder: (context, setState) { double value = 0.5; return Slider(value: value, onChanged: (v) => setState(() => value = v)); }))),
    ),
  );
}
