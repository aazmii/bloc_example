import 'package:bloc_example/src/logic/cubit/counter.cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key, this.title});
  final String? title;
  @override
  Widget build(BuildContext context) {
    // return Scaffold(appBar: AppBar());
    return Scaffold(
      appBar: AppBar(title: Text(title ?? '')),
      body: Center(
        child: Column(
          children: [
            BlocConsumer<CounterCubit, CounterState>(
              builder: (context, state) {
                return Text(state.counterValue.toString());
              },
              listener: (context, state) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.hasIncremented ?? false ? 'Incremented ' : 'Decremented')));
              },
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/third');
              },
              child: Text('Navigate to 3rd screen'),
            ),
          ],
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
