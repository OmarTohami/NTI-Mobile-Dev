import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/colors_manager.dart';
import '../../../core/note_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  final Random _random = Random();

  void addNote({required String title, required String body}) {
    final trimmedTitle = title.trim();
    final trimmedBody = body.trim();

    String finalTitle;
    String finalBody;

    if (trimmedTitle.isEmpty && trimmedBody.isEmpty) {
      finalTitle = 'Title';
      finalBody = 'Type something...';
    } else if (trimmedTitle.isEmpty) {
      finalTitle = '';
      finalBody = trimmedBody;
    } else if (trimmedBody.isEmpty) {
      finalTitle = trimmedTitle;
      finalBody = '';
    } else {
      finalTitle = trimmedTitle;
      finalBody = trimmedBody;
    }

    var index = _random.nextInt(ColorsManager.noteColors.length);
    if (state.notes.isNotEmpty &&
        ColorsManager.noteColors[index] == state.notes.last.color) {
      index = (index + 1) % ColorsManager.noteColors.length;
    }

    final note = Note(
      title: finalTitle,
      body: finalBody,
      color: ColorsManager.noteColors[index],
    );

    emit(HomeState(notes: [...state.notes, note]));
  }

  void requestOpenEditor() {
    emit(HomeState(notes: state.notes, openEditor: true));
  }

  void editorOpened() {
    emit(HomeState(notes: state.notes, openEditor: false));
  }
}