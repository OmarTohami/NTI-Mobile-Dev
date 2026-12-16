import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/bmi_model.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';
import 'package:flutter_application_1/features/home/widgets/age_and_weight.dart';
import 'package:flutter_application_1/features/home/widgets/gender_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String genderName = '';
  double height = 150;
  int age = 20;
  int weight = 70;
  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 25),
            Row(
              children: [
                GenderCard(
                  icon: Icons.male,
                  title: 'Male',
                  isSelected: genderName == 'male',
                  ontap: () {
                    setState(() {
                      genderName = 'male';
                    });
                  },
                ),
                GenderCard(
                  icon: Icons.female,
                  title: 'Female',
                  isSelected: genderName == 'female',
                  ontap: () {
                    setState(() {
                      genderName = 'female';
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 25),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text('height', style: StyleManager.white30Bold),
                  Text(
                    '${height.toInt()} cm ',
                    style: StyleManager.white30Bold,
                  ),
                  Slider(
                    activeColor: ColorsManager.secColor,
                    min: 100,
                    max: 200,
                    value: height,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Row(
              children: [
                AgeAndWieghtCard(isAge: true, age: age, wieght: weight),
                AgeAndWieghtCard(isAge: false, age: age, wieght: weight),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 130,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            final model = BmiModel(
              gender: genderName,
              height: height,
              age: age,
              weight: weight,
            );
            Navigator.pushNamed(context, 'result_screen', arguments: model);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.secColor,
            shape: const RoundedRectangleBorder(),
          ),
          child: Text('Calculate', style: StyleManager.white30Bold),
        ),
      ),
    );
  }
}
