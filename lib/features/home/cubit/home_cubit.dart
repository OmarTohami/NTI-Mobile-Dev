import 'package:flutter_application_1/core/data_source/hive_data_source.dart';
import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_application_1/features/home/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(super.initialState);
  final HiveDataSource _dataSource = HiveDataSource();

  // Save
  Future<void> saveUser(UserModel user) async {
    await _dataSource.create(user);
    emit(SaveState());
  }

  // Get
  void getUser() {
    UserModel? user = _dataSource.read();
    emit(GetState(user: user));
  }

  // Delete
  Future<void> deleteUser() async {
    await _dataSource.delete();
    emit(DeleteState());
  }
}