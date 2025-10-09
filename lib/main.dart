import 'package:bloc_example/src/presentation/app.router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(onGenerateRoute: _appRouter.onGenerateRoute);
  }

  @override
  dispose() {
    _appRouter.onDisponse();
    super.dispose();
  }
}
