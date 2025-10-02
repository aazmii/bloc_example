import 'package:bloc_example/src/counter.cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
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
