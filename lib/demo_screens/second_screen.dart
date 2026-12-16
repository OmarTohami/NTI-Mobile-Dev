import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Text('Second Screen', style: TextStyle(fontSize: 30))),
          ElevatedButton(
            onPressed: () => {Navigator.pop(context)},
            child: Text('Go to Screen 1'),
          ),
        ],
      ),
    );
  }
}
