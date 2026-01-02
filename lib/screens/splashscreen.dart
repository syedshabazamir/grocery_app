import 'package:expense_app/screens/onboardingscreen.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splash, 
      body: Center(
        child: Image.asset("assets/images/splashpicture.png",
          width: 180,
        ),
      ),
    );
  }
}
