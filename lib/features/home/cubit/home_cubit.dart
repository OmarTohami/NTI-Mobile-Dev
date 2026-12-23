import 'dart:math';

import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/data_soruce/hive_data_source.dart';
import 'package:flutter_application_1/core/note_model.dart';
import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  final HiveDataSource _dataSource;
  final Random random = Random();

  HomeCubit()
      : _dataSource = HiveDataSource(),
        super(HomeInit(notes: [])) {
    emit(HomeInit(notes: _dataSource.readNotes()));
  }

  void addNote({required String title, required String body}) {
    final finalTitle = title.trim().isEmpty ? 'Title' : title.trim();
    final finalBody = body.trim().isEmpty ? 'Type something...' : body.trim();

    int index = random.nextInt(ColorsManager.noteColors.length);
    if (state.notes.isNotEmpty &&
        ColorsManager.noteColors[index] == state.notes.last.color) {
      index = (index + 1) % ColorsManager.noteColors.length;
    }

    final note = Note(
      title: finalTitle,
      body: finalBody,
      colorValue: ColorsManager.noteColors[index].toARGB32(),
    );

    List<Note> updatedNotes = List.from(state.notes);
    updatedNotes.add(note);
    _dataSource.saveNotes(updatedNotes);
    emit(HomeUpdated(notes: updatedNotes));
  }

  void deleteNote(int index) {
    List<Note> updatedNotes = List.from(state.notes);
    updatedNotes.removeAt(index);
    _dataSource.saveNotes(updatedNotes);
    emit(HomeDeleted(notes: updatedNotes));
  }

  void openEditor() {
    emit(HomeOpenEditor(notes: state.notes));
  }
}