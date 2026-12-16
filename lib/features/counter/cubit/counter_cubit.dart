import 'package:flutter_application_1/features/counter/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterStates> {
  CounterCubit() : super(InitialState(counter: 0));

  void incrementCounter(){
    emit(IncrementState(counter: state.counter + 1));
  }

  void decrementCounter(){
    emit(DecrementState(counter: state.counter - 1));
  }
}
