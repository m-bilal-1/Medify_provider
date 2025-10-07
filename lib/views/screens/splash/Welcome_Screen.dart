import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8, // 80% of screen width
          height: MediaQuery.of(context).size.width * 0.8, // keeps it square
          constraints: const BoxConstraints(
            maxWidth: 500, // your specified limit
            maxHeight: 500,
          ),
          child: Image.asset(
            'assets/Blue Simple Modern Medical Clinic Logo 1.png',
            fit: BoxFit.contain, // keeps full image visible
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}
