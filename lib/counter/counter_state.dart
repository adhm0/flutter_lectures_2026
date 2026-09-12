abstract class CounterState {}

class InitialCounterState extends CounterState {}

class IncrementCounterState extends CounterState {
    final msg;
  IncrementCounterState(this.msg);
}

class DecrementCounterState extends CounterState {
  final msg;
  DecrementCounterState(this.msg);
}
