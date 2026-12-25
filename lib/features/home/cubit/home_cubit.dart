import 'package:flutter_application_1/core/data_source/hive_data_source.dart';
import 'package:flutter_application_1/features/auth/models/auth_model.dart';
import 'package:flutter_application_1/features/home/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HiveDataSource dataSource = HiveDataSource();
  HomeCubit() : super(HomeInit()) {
    final data = dataSource.read();
    emit(HomeData(authModel: data));
  }

  AuthModel? auth;
}
