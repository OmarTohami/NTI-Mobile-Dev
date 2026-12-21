import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/bmi_model.dart';
import 'package:flutter_application_1/core/colors_manager.dart';
import 'package:flutter_application_1/core/style_manager.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/cubit/home_state.dart';
import 'package:flutter_application_1/features/home/widgets/age_and_weight.dart';
import 'package:flutter_application_1/features/home/widgets/gender_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        padding: EdgeInsets.all(w * 0.02),
        child: Column(
          children: [
            SizedBox(height: h * 0.03),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GenderCard(
                      icon: Icons.male,
                      title: 'Male',
                      isSelected: state.gender == 'male',
                      ontap: () {
                        context.read<HomeCubit>().selectGender('male');
                      },
                    ),
                    GenderCard(
                      icon: Icons.female,
                      title: 'Female',
                      isSelected: state.gender == 'female',
                      ontap: () {
                        context.read<HomeCubit>().selectGender('female');
                      },
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: h * 0.03),
            Container(
              padding: EdgeInsets.symmetric(vertical: h * 0.025),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      Text('height', style: StyleManager.white30Bold),
                      Text(
                        '${state.height.toInt()} cm ',
                        style: StyleManager.white30Bold,
                      ),
                      Slider(
                        activeColor: ColorsManager.secColor,
                        min: 100,
                        max: 200,
                        value: state.height,
                        onChanged: (value) {
                          context.read<HomeCubit>().changeHeight(value);
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: h * 0.03),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AgeAndWieghtCard(
                      isAge: true,
                      age: state.age,
                      weight: state.weight,
                      onIncrement: context.read<HomeCubit>().incrementAge,
                      onDecrement: context.read<HomeCubit>().decrementAge,
                    ),
                    AgeAndWieghtCard(
                      isAge: false,
                      age: state.age,
                      weight: state.weight,
                      onIncrement: context.read<HomeCubit>().incrementWeight,
                      onDecrement: context.read<HomeCubit>().decrementWeight,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: h * 0.12,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            final HomeState currState = context.read<HomeCubit>().state;
            final model = BmiModel(
              gender: currState.gender,
              height: currState.height,
              age: currState.age,
              weight: currState.weight,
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