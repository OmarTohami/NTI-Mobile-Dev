import 'package:flutter/material.dart';

import '../../../core/colors_manager.dart';

class EditorTopBar extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onSave;

  const EditorTopBar({
    super.key,
    required this.onBack,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new, color: ColorsManager.text),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.visibility_outlined, color: ColorsManager.text),
          ),
          IconButton(
            onPressed: onSave,
            icon: const Icon(Icons.save_outlined, color: ColorsManager.text),
          ),
        ],
      ),
    );
  }
}