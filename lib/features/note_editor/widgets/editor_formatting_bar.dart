import 'package:flutter/material.dart';

import '../../../core/colors_manager.dart';

class EditorFormattingBar extends StatelessWidget {
  const EditorFormattingBar({super.key});

  static const List<IconData> _icons = [
    Icons.format_bold,
    Icons.format_italic,
    Icons.format_underlined,
    Icons.link,
    Icons.format_align_left,
    Icons.format_list_bulleted,
    Icons.format_list_numbered,
    Icons.code,
    Icons.title,
    Icons.functions,
    Icons.check_box_outlined,
    Icons.format_quote,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: _icons.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (context, index) {
          return IconButton(
            onPressed: () {},
            icon: Icon(_icons[index], color: ColorsManager.text),
          );
        },
      ),
    );
  }
}