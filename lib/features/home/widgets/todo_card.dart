// Karim Toson || kareemtoson1@gmail.com || Fri Dec 18 2026 16:48:39

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class TodoCard extends StatelessWidget {
  final String title;
  final Function() onDelete;
  const TodoCard({super.key, required this.title, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: StyleManager.titleStyle),
          IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
        ],
      ),
    );
  }
}