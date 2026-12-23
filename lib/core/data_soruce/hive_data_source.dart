import 'package:hive_flutter/hive_flutter.dart';

import '../note_model.dart';

class HiveDataSource {
  Box<Note> get _box => Hive.box<Note>('notesBox');

  List<Note> readNotes() => _box.values.toList();

  Future<void> saveNotes(List<Note> notes) async {
    await _box.clear();
    await _box.addAll(notes);
  }
}