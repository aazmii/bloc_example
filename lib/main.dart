import 'package:bloc_example/src/logic/cubit/counter.cubit.dart';
import 'package:bloc_example/src/presentation/home.screen.dart';
import 'package:bloc_example/src/presentation/second.screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final _counterCubit = CounterCubit();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(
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
      ),
    );
  }
}
