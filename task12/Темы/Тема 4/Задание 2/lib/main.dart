import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 2',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 2: Парсер списка регионов:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: FutureBuilder<String>(future: rootBundle.loadString('assets/data/config.json'), builder: (context, snapshot) => snapshot.hasData ? SelectableText(snapshot.data!) : const CircularProgressIndicator()))),
    ),
  );
}
