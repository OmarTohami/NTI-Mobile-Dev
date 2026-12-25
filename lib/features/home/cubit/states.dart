import 'package:flutter_application_1/features/home/models/user_model.dart';

sealed class HomeState {}

class HomeInit extends HomeState {}

class SaveState extends HomeState {}

class GetState extends HomeState {
  final UserModel? user;
  GetState({required this.user});
}

class DeleteState extends HomeState {}