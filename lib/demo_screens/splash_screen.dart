import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Center(child: Image.asset('assets/logo.png')),
            SizedBox(height: 50),
            SizedBox(
              width: 370,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, 'design2'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8A00FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Start',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
