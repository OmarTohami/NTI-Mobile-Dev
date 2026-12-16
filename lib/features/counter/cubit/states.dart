abstract class CounterStates {
  final int counter;
  CounterStates({required this.counter});
}

class InitialState extends CounterStates {
  InitialState({required super.counter});
}

class IncrementState extends CounterStates{
  IncrementState({required super.counter});
}

class DecrementState extends CounterStates{
  DecrementState({required super.counter});
}