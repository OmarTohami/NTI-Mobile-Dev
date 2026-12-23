import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/cubit/states.dart';
import 'package:flutter_application_1/features/home_screen.dart';
import 'package:flutter_application_1/features/cubit/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('myBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => HomeCubit(HomeInit()),
        child: const HomeScreen(),
      ),
    );
  }
}