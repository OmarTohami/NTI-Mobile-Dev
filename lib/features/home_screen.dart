import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/core/styles/style_manager.dart';
import 'package:flutter_application_1/features/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/cubit/states.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _controller;
  late String name;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is SaveState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Saved'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is DeleteState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Deleted'),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is GetState) {
            if (state.name.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Not found'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
        builder: (context, state) {
          name = state is GetState ? state.name : '';
          return Center(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                SizedBox(
                  width: w * 0.8,
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Your Name..',
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeCubit>().saveName(_controller.text);
                      },
                      child: const Text('save'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeCubit>().getName();
                      },
                      child: const Text('get'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeCubit>().deleteName();
                      },
                      child: const Text('delete'),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text('My name is $name', style: StyleManager.style),
              ],
            ),
          );
        },
      ),
    );
  }
}
