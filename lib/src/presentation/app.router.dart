import 'package:bloc_example/src/logic/cubit/counter.cubit.dart';
import 'package:bloc_example/src/presentation/home.screen.dart';
import 'package:bloc_example/src/presentation/second.screen.dart';
import 'package:bloc_example/src/presentation/third.screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  final _counterCubit = CounterCubit();
  Route? onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _counterCubit,
            child: HomeScreen(title: 'Home'),
          ),
        );
      case '/second':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _counterCubit,
            child: SecondScreen(title: 'Second'),
          ),
        );

      case '/third':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _counterCubit,
            child: ThirdScreen(title: 'Third'),
          ),
        );

      default:
        return null;
    }
  }

  void onDisponse() {
    _counterCubit.close();
  }
}
