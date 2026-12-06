import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 20',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 20: Аудит производительности SVG:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const SelectableText('Проверка ресурсов: дубликаты, размеры, плотности и доступность файлов'))),
    ),
  );
}
