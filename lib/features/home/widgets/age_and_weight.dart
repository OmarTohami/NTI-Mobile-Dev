import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class AgeAndWieghtCard extends StatelessWidget {
  final int age;
  final int weight;
  final bool isAge;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const AgeAndWieghtCard({
    super.key,
    required this.age,
    required this.weight,
    required this.isAge,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              isAge ? 'Age' : 'Weight',
              style: StyleManager.white30Bold,
            ),
            Text(
              isAge ? age.toString() : weight.toString(),
              style: StyleManager.white30Bold,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: onDecrement,
                  style: ElevatedButton.styleFrom(
                    elevation: 10,
                    shape: const CircleBorder(),
                  ),
                  child: const Icon(Icons.remove),
                ),
                ElevatedButton(
                  onPressed: onIncrement,
                  style: ElevatedButton.styleFrom(
                    elevation: 10,
                    shape: const CircleBorder(),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}