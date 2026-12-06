import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 36',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 36: Чтение файла Markdown:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Markdown(data: '# История изменений\n\nЛокальный файл документации.'))),
    ),
  );
}
