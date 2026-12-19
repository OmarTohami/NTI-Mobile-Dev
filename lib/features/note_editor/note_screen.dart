import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/colors_manager.dart';
import '../../core/text_manager.dart';
import '../home/cubit/home_cubit.dart';
import 'widgets/editor_formatting_bar.dart';
import 'widgets/editor_top_bar.dart';

class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({super.key});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    context.read<HomeCubit>().addNote(
          title: _titleController.text,
          body: _bodyController.text,
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            EditorTopBar(
              onBack: () => Navigator.pop(context),
              onSave: _save,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _titleController,
                      style: TextManager.style,
                      cursorColor: ColorsManager.text,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                        hintStyle: TextManager.style,
                        border: InputBorder.none,
                      ),
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: TextField(
                        controller: _bodyController,
                        style: TextManager.style,
                        cursorColor: ColorsManager.text,
                        decoration: const InputDecoration(
                          hintText: 'Type something...',
                          hintStyle: TextManager.style,
                          border: InputBorder.none,
                        ),
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const EditorFormattingBar(),
          ],
        ),
      ),
    );
  }
}