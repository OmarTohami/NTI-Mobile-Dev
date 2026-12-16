import 'dart:math';
import 'package:flutter/material.dart';

class BmiModel {
  final String gender;
  final double height;
  final int age;
  final int weight;

  const BmiModel({
    required this.gender,
    required this.height,
    required this.age,
    required this.weight,
  });

  double get bmi => weight / pow(height / 100, 2);

  String get category {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  Color get categoryColor {
    if (bmi < 18.5) return Colors.orange;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.deepOrange;
    return Colors.red;
  }

  String get message {
    switch (category) {
      case 'Underweight':
        return 'You Have a Low Body Weight, Try to Eat More.';
      case 'Normal':
        return 'You Have a Normal Body Weight, Good Job.';
      case 'Overweight':
        return 'You Have a High Body Weight, Try to Exercise More.';
      default:
        return 'Your Body Weight Is Too High, Consider Seeing a Doctor.';
    }
  }
}