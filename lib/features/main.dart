import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/home_screen.dart';
import 'package:flutter_application_1/features/result/result_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => MultiBlocProvider(
          providers: [BlocProvider(create: (context) => HomeCubit())],
          child: HomeScreen(),
        ),
        'result': (context) => BlocProvider(
          create: (context) => HomeCubit(),
          child: ResultScreen(),
        ),
        'splash': (context) => BlocProvider(
          create: (context) => HomeCubit(),
          child: ResultScreen(),
        ),
      },
    );
  }
}
