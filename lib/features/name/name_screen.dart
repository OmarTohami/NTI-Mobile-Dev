import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/name/cubit/name_cubit.dart';
import 'package:flutter_application_1/features/name/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameScreen extends StatelessWidget {
  const NameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter your name',
                ),
                onChanged: (value) {
                  context.read<NameCubit>().updateName(value);
                },
              ),
              SizedBox(height: 20),
              BlocBuilder<NameCubit, NameStates>(
                builder: (context, state) {
                  return Text(state.name, style: TextStyle(fontSize: 24));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
