import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/colors_manager.dart';
import '../note_editor/note_screen.dart';
import 'cubit/home_cubit.dart';
import 'cubit/home_state.dart';
import 'widgets/home_header.dart';
import 'widgets/note_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeader(),
            Expanded(
              child: BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {
                  if (state.openEditor) {
                    context.read<HomeCubit>().editorOpened();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<HomeCubit>(),
                          child: const NoteEditorScreen(),
                        ),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state.notes.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: state.notes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) =>
                        NoteCard(note: state.notes[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<HomeCubit>().requestOpenEditor(),
        backgroundColor: ColorsManager.text,
        foregroundColor: ColorsManager.background,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}