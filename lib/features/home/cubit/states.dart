import 'package:flutter_application_1/core/note_model.dart';

sealed class HomeStates {
  final List<Note> notes;
  HomeStates({required this.notes});
}

class HomeInit extends HomeStates {
  HomeInit({required super.notes});
}

class HomeUpdated extends HomeStates {
  HomeUpdated({required super.notes});
}

class HomeOpenEditor extends HomeStates {
  HomeOpenEditor({required super.notes});
}

class HomeDeleted extends HomeStates {
  HomeDeleted({required super.notes});
}