import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class GenderCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final Function() ontap;

  const GenderCard({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final h = size.height;
    final w = size.width;

    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: w * 0.47,
        padding: EdgeInsets.symmetric(vertical: h * 0.03),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.secColor
              : Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, size: h * 0.12, color: Colors.white),
            Text(title, style: StyleManager.white30Bold),
          ],
        ),
      ),
    );
  }
}