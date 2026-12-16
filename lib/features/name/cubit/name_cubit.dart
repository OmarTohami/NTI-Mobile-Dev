import 'package:flutter_application_1/features/name/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameCubit extends Cubit<NameStates> {
  NameCubit() : super(InitialState(name: ''));

  void updateName(String newName) {
    emit(UpdateState(name: newName));
  }
}