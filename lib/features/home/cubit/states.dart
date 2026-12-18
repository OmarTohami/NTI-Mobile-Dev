sealed class HomeStates {
  final List<String> todos;
  HomeStates({required this.todos});
}

class HomeInit extends HomeStates {
  HomeInit({required super.todos});
}

class HomeAdded extends HomeStates {
  HomeAdded({required super.todos});
}

class HomeDeleted extends HomeStates {
  HomeDeleted({required super.todos});
}
