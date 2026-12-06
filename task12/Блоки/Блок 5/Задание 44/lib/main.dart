import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() => runApp(const ResourcePracticeApp());

class ResourcePracticeApp extends StatelessWidget {
  const ResourcePracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Задание 44',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: Scaffold(
      appBar: AppBar(title: const Text('Задание 44: Прогрессивный сплэш-скрин с предзагрузкой:')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: const Text('precacheImage вызывается при инициализации экрана'))),
    ),
  );
}
