import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const WidgetPracticeApp());

class WidgetPracticeApp extends StatelessWidget {
  const WidgetPracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Практическая работа 13',
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
    home: const DemoScreen(),
    routes: {'/details': (_) => const Scaffold(body: Center(child: Text('Экран маршрута')))},
  );
}

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});
  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> with WidgetsBindingObserver {
  int count = 0;
  int seconds = 0;
  bool running = false;
  bool liked = false;
  bool enabled = true;
  bool showPassword = false;
  int tab = 0;
  double progress = .65;
  double volume = .4;
  String message = 'Готово к работе';
  final formKey = GlobalKey<FormState>();
  final textController = TextEditingController();
  List<String> tasks = ['Задача A', 'Задача B', 'Задача C'];
  Timer? timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (running && mounted) setState(() => seconds++);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (mounted) setState(() => message = 'Состояние приложения: $state');
  }

  @override
  void dispose() {
    timer?.cancel();
    textController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Практическая работа №13'), centerTitle: true),
    drawer: Drawer(child: SafeArea(child: Column(children: const [ListTile(leading: Icon(Icons.home), title: Text('Главная')), ListTile(leading: Icon(Icons.widgets), title: Text('Виджеты')), ListTile(leading: Icon(Icons.settings), title: Text('Настройки'))]))),
    body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 560), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('Задание 1: Таймер на базе StatefulWidget', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 20),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainer, borderRadius: BorderRadius.circular(16)), child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text('${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}', style: Theme.of(context).textTheme.displayMedium), const SizedBox(height: 12), Wrap(spacing: 8, children: [FilledButton(onPressed: () => setState(() => running = true), child: const Text('Старт')), OutlinedButton(onPressed: () => setState(() => running = false), child: const Text('Пауза')), TextButton(onPressed: () => setState(() { seconds = 0; running = false; }), child: const Text('Сброс'))]), Text(running ? 'Секундомер активен' : 'Пауза')]))),
      const SizedBox(height: 16),
      Text('Состояние: $message', textAlign: TextAlign.center),
      const SizedBox(height: 8),
    ]))))),
    floatingActionButton: FloatingActionButton(onPressed: () => setState(() => count++), child: const Icon(Icons.add)),
  );
}
