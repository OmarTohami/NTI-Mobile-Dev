import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/auth/create_auth_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = 'SplashScreen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    goToAuth(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Image.asset(AppAssets.splashPath)));
  }
}

void goToAuth(BuildContext context) {
  Future.delayed(const Duration(seconds: 2), () {
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, CreateAuthScreen.routeName);
  });
}
