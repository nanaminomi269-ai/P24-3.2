import 'package:flutter/material.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 42',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 42: Профилирование памяти утечек растра:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const SelectableText('Проверка ресурсов: дубликаты, размеры, плотности и доступность файлов'))),
    ),
  );
}
