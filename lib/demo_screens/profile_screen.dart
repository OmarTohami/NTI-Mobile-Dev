import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> me =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Text(me['name'], style: TextStyle(fontSize: 30))),
          ElevatedButton(
            onPressed: () => {
              Navigator.pushNamedAndRemoveUntil(
                context,
                'dashboard_screen',
                arguments: {'name': 'bemo', 'age': 21},
                (route) => false,
              ),
            },
            child: Text('Go to Dashboard Screen'),
          ),
        ],
      ),
    );
  }
}
