import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/bmi_model.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = ModalRoute.of(context)!.settings.arguments as BmiModel;
    final size = MediaQuery.sizeOf(context);
    final h = size.height;
    final w = size.width;

    return Scaffold(
      backgroundColor: ColorsManager.primalryColor,
      appBar: AppBar(
        title: Text('BMI', style: StyleManager.white30Bold),
        centerTitle: true,
        backgroundColor: ColorsManager.primalryColor,
        elevation: 10,
        shadowColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.all(w * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Result',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: h * 0.02),
            Container(
              width: w * 0.88,
              height: h * 0.6,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  Text(
                    model.category,
                    style: TextStyle(
                      color: model.categoryColor,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    model.bmi.toStringAsFixed(1),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    model.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ],
              ),
            ),
            SizedBox(height: h * 0.02),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: h * 0.12,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.secColor,
            shape: const RoundedRectangleBorder(),
          ),
          child: Text('Re-calculate', style: StyleManager.white30Bold),
        ),
      ),
    );
  }
}
