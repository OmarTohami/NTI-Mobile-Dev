import 'package:flutter/material.dart';

import '../../../core/note_model.dart';
import '../../../core/text_manager.dart';

class NoteCard extends StatelessWidget {
  final Note note;

  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final cardTextStyle = TextManager.style.copyWith(color: Colors.black);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: note.color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (note.title.isNotEmpty)
            Text(note.title, style: cardTextStyle),
          if (note.title.isNotEmpty && note.body.isNotEmpty)
            const SizedBox(height: 4),
          if (note.body.isNotEmpty)
            Text(note.body, style: cardTextStyle),
        ],
      ),
    );
  }
}