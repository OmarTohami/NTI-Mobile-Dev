import 'package:flutter_application_1/features/auth/models/auth_model.dart';

sealed class HomeStates {}

class HomeInit extends HomeStates {}

class HomeData extends HomeStates {
  final AuthModel? authModel;

  HomeData({required this.authModel});
  
}
