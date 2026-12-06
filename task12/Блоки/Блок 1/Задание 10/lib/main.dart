import 'package:flutter/material.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 10',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 10: Кэш-менеджер для ассетов:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('Управление imageCache и пакетной предзагрузкой ресурсов'))),
    ),
  );
}
