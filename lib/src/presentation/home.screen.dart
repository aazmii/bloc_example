import 'package:bloc_example/src/logic/cubit/counter.cubit.dart';
import 'package:bloc_example/src/presentation/second.screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.title});
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title ?? '')),
      body: Column(
        children: [
          Center(
            child: BlocConsumer<CounterCubit, CounterState>(
              builder: (context, state) {
                return Text(state.counterValue.toString());
              },
              listener: (context, state) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.hasIncremented ?? false ? 'Incremented ' : 'Decremented')));
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    // value: CounterCubit(),// wrong to provide new instance
                    value: BlocProvider.of<CounterCubit>(context),
                    // value: context.read<CounterCubit>(),
                    child: SecondScreen(title: 'Second Screen'),
                  ),
                ),
              );
            },
            child: Text('Navigate'),
          ),
        ],
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {
              BlocProvider.of<CounterCubit>(context).decrement();
            },
            icon: Icon(Icons.remove),
          ),
          IconButton(
            onPressed: () {
              BlocProvider.of<CounterCubit>(context).increment();
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
