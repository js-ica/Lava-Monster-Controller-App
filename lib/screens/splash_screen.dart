import 'dart:async';
import 'package:flutter/material.dart';

import 'control_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const ControlScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFF39FF14),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF39FF14).withValues(alpha: 0.6),
                    blurRadius: 25,
                    spreadRadius: 8,
                  ),
                ],
              ),
              child: const Icon(
                Icons.smart_toy,
                size: 100,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "ALPHA BOT",
              style: TextStyle(
                color: Color(0xFF39FF14),
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Robot Controller",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 60),

            const CircularProgressIndicator(
              color: Color(0xFF00D4FF),
            ),
          ],
        ),
      ),
    );
  }
}