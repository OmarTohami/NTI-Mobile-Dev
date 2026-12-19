import 'dart:math';

import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/note_model.dart';
import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInit(notes: []));

  final Random random = Random();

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
      color: ColorsManager.noteColors[index],
    );

    List<Note> updatedNotes = List.from(state.notes);
    updatedNotes.add(note);
    emit(HomeUpdated(notes: updatedNotes));
  }

  void deleteNote(int index) {
    List<Note> updatedNotes = List.from(state.notes);
    updatedNotes.removeAt(index);
    emit(HomeDeleted(notes: updatedNotes));
  }

  void openEditor() {
    emit(HomeOpenEditor(notes: state.notes));
  }
}