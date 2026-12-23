import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/note_editor/widgets/editor_top_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({super.key});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController titleController;
  late TextEditingController bodyController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    bodyController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  void save() {
    context.read<HomeCubit>().addNote(
      title: titleController.text,
      body: bodyController.text,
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
            EditorTopBar(onBack: () => Navigator.pop(context), onSave: save),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: titleController,
                      style: StyleManager.editorStyle,
                      cursorColor: ColorsManager.text,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                        hintStyle: StyleManager.editorStyle,
                        border: InputBorder.none,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: TextField(
                        controller: bodyController,
                        style: StyleManager.editorStyle,
                        cursorColor: ColorsManager.text,
                        decoration: const InputDecoration(
                          hintText: 'Type something...',
                          hintStyle: StyleManager.editorStyle,
                          border: InputBorder.none,
                        ),
                        maxLines: null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
