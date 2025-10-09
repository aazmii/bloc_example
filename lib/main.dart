import 'package:bloc_example/src/logic/cubit/counter.cubit.dart';
import 'package:bloc_example/src/presentation/home.screen.dart';
import 'package:bloc_example/src/presentation/second.screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final _counterCubit = CounterCubit();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => BlocProvider.value(value: _counterCubit, child: HomeScreen()),
        '/second': (context) => BlocProvider.value(
          value: _counterCubit,
          child: SecondScreen(title: 'Second'),
        ),
        '/third': (context) => BlocProvider.value(
          value: _counterCubit,
          child: SecondScreen(title: 'Third'),
        ),
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _counterCubit.close();
  }
}
