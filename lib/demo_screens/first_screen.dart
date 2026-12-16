import 'package:flutter/material.dart';
import 'package:flutter_application_1/demo_screens/second_screen.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Text('First Screen', style: TextStyle(fontSize: 30))),
          ElevatedButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SecondScreen()),
              ),
            },
            child: Text('Go to Screen 2'),
          ),
        ],
      ),
    );
  }
}
