import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_application_1/features/home/widgets/note_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Row(
                children: [Text('Notes', style: StyleManager.headerStyle)],
              ),
            ),
            Expanded(
              child: BlocConsumer<HomeCubit, HomeStates>(
                listener: (context, state) {
                  if (state is HomeOpenEditor) {
                    Navigator.pushNamed(context, 'editor_screen');
                  }
                  if (state is HomeDeleted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Note deleted',
                          style: TextStyle(color: ColorsManager.delete),
                        ),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: state.notes.length,
                    separatorBuilder: (context, state) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final note = state.notes[index];
                      return Dismissible(
                        key: ObjectKey(note),
                        direction: DismissDirection.horizontal,
                        background: Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        secondaryBackground: Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (state) {
                          context.read<HomeCubit>().deleteNote(index);
                        },
                        child: NoteCard(note: note),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<HomeCubit>().openEditor(),
        backgroundColor: ColorsManager.text,
        foregroundColor: ColorsManager.background,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
