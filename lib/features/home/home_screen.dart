import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/core/styles/style_manager.dart';
import 'package:flutter_application_1/features/home/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_application_1/features/home/models/user_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _controller;
  late TextEditingController _controller2;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller2 = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: w * 0.8,
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Your Name..',
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: w * 0.8,
              child: TextField(
                controller: _controller2,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Your Age..',
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    final user = UserModel(
                      name: _controller.text,
                      age: int.tryParse(_controller2.text) ?? 0,
                    );
                    context.read<HomeCubit>().saveUser(user);
                  },
                  child: const Text('save'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeCubit>().getUser();
                  },
                  child: const Text('get'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeCubit>().deleteUser();
                  },
                  child: const Text('delete'),
                ),
              ],
            ),
            const SizedBox(height: 30),
            BlocConsumer<HomeCubit, HomeState>(
              listener: (context, state) {
                if (state is SaveState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Saved'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else if (state is DeleteState) {
                  _controller.clear();
                  _controller2.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Deleted'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else if (state is GetState) {
                  final user = state.user;
                  if (user == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Not found'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else {
                    _controller.text = user.name;
                    _controller2.text = user.age.toString();
                  }
                }
              },
              builder: (context, state) {
                final user = (state is GetState && state.user != null)
                    ? state.user!
                    : UserModel(name: '', age: 0);
                return Column(
                  children: [
                    Text('My name is ${user.name}', style: StyleManager.style),
                    const SizedBox(height: 15),
                    Text('My age is ${user.age}', style: StyleManager.style),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
