import 'package:flutter_application_1/core/data_source/hive_data_source.dart';
import 'package:flutter_application_1/features/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(super.initialState);
  final HiveDataSource _dataSource = HiveDataSource();

  // Save
  Future<void> saveName(String newName) async {
    await _dataSource.create(newName);
    emit(SaveState());
  }

  // Get
  void getName() {
    String name = _dataSource.read();
    emit(GetState(name: name));
  }

  // delete
  Future<void> deleteName() async {
    await _dataSource.delete();
    emit(DeleteState());
  }
}
