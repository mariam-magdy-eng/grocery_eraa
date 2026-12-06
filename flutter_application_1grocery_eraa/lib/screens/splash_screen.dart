import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/custom_navigation_bar.dart';
import 'package:flutter_application_1grocery_eraa/screens/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    nextPage();
    super.initState();
  }

  void nextPage() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff53B175),
      body: Center(child: Image.asset("assets/logo.png")),
    );
  }
}
