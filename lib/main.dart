import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/cubit/home_state.dart';
import 'package:flutter_application_1/features/home/home_screen.dart';
import 'package:flutter_application_1/features/result/result_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(FirstApp());
}

class FirstApp extends StatelessWidget {
  const FirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(
        HomeState(age: 20, height: 150, weight: 80, gender: 'male'),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
        routes: {'result_screen': (context) => ResultScreen()},
      ),
    );
  }
}
