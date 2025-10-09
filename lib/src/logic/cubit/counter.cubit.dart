import 'package:bloc/bloc.dart';
part 'counter.state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(counterValue: 1));
  void increment() => emit(CounterState(counterValue: state.counterValue + 1, hasIncremented: true));
  void decrement() => emit(CounterState(counterValue: state.counterValue - 1, hasIncremented: false));
}
