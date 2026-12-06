import 'package:flutter/material.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 40',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 40: Пакетная распаковка ZIP-архива ассетов:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('Распаковка локального ZIP во внутреннее хранилище выполняется сервисом приложения'))),
    ),
  );
}
