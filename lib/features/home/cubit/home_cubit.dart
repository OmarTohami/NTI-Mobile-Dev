import 'package:flutter_application_1/features/home/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(super.initialState);

  void selectGender(String selectedGender) {
    emit(state.copyWith(gender: selectedGender));
  }

  void changeHeight(double newheight) {
    emit(state.copyWith(height: newheight));
  }

  void incrementAge() {
    emit(state.copyWith(age: state.age + 1));
  }

  void decrementAge() {
    if(state.age <= 0) return;
    emit(state.copyWith(age: state.age - 1));
  }

  void incrementWeight() {
    emit(state.copyWith(weight: state.weight + 1));
  }

  void decrementWeight() {
    if(state.weight <= 0) return;
    emit(state.copyWith(weight: state.weight - 1));
  }
}
