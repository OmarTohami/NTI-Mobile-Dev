import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/colors_manager.dart';

class StyleManager {
  static const TextStyle headerStyle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: ColorsManager.text,
  );

  static const TextStyle editorStyle = TextStyle(
    fontSize: 16,
    color: ColorsManager.text,
  );

  static const TextStyle cardStyle = TextStyle(
    fontSize: 16,
    color: Colors.black,
  );
}