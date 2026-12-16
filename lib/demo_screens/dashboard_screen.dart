import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> bemo =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Text(bemo['name'], style: TextStyle(fontSize: 30))),
          ElevatedButton(
            onPressed: () => {Navigator.pushNamed(context, '/')},
            child: Text('Go to Black Screen'),
          ),
        ],
      ),
    );
  }
}
