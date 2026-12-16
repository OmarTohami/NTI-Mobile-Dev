import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/items/cubit/item_cubit.dart';
import 'package:flutter_application_1/features/items/item_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => ItemsCubit(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ItemsScreen(),
      ),
    ),
  );
}
