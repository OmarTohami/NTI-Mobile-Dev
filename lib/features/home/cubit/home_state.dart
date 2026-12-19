import 'package:flutter_application_1/core/note_model.dart';

class HomeState {
  final List<Note> notes;
  final bool openEditor;

  const HomeState({
    this.notes = const [],
    this.openEditor = false,
  });
}