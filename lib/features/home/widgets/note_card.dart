import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/note_model.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: note.color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(note.title, style: StyleManager.cardStyle),
          const SizedBox(height: 4),
          Text(note.body, style: StyleManager.cardStyle),
        ],
      ),
    );
  }
}
