import 'package:flutter/material.dart';

import '../../../core/colors_manager.dart';
import '../../../core/text_manager.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
      child: Row(
        children: [
          const Expanded(
            child: Text('Notes', style: TextManager.style),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: ColorsManager.text),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.info_outline, color: ColorsManager.text),
          ),
        ],
      ),
    );
  }
}