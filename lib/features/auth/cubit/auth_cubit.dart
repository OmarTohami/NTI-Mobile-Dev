import 'package:flutter_application_1/features/auth/cubit/auth_states.dart';
import 'package:flutter_application_1/features/auth/models/auth_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInit());

  Box<AuthModel> get _box => Hive.box<AuthModel>('authBox');

  // Create / Save user
  Future<void> createUser(AuthModel auth) async {
    try {
      await _box.put('auth', auth);
      emit(AuthSuccess(email: auth.email));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  // Read user
  AuthModel? getUser() => _box.get('auth');
}