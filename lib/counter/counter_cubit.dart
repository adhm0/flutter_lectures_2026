import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_lectures/counter/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(InitialCounterState());

  int counter = 0;

  increment() {
    counter++;
    emit(IncrementCounterState('${counter} Incremented'));
  }

  decrement() {
    counter--;
    emit(DecrementCounterState('${counter} Decremented'));
  }
}
