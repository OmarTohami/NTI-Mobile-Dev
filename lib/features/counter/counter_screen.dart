import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/counter/cubit/counter_cubit.dart';
import 'package:flutter_application_1/features/counter/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('parent build');
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          BlocBuilder<CounterCubit, CounterStates>(
            builder: (context, state) {
              return Center(
                child: Text("${state.counter}", style: TextStyle(fontSize: 30)),
              );
            },
          ),
          Row(
            mainAxisAlignment: .center,
            children: [
              ElevatedButton(
                onPressed: () {
                  context.read<CounterCubit>().decrementCounter();
                },
                child: Icon(Icons.minimize),
              ),
              SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  context.read<CounterCubit>().incrementCounter();
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
