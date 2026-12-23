sealed class HomeState {}

class HomeInit extends HomeState {}

class SaveState extends HomeState {}

class GetState extends HomeState {
  final String name;
  GetState({required this.name});
}

class DeleteState extends HomeState {}
