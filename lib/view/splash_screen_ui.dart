import 'package:flutter/material.dart';
import 'dart:async';
import 'home_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});

  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeUI()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(color: const Color(0xFFFF7A00).withOpacity(0.08), blurRadius: 30, offset: const Offset(0, 10)),
                ]
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Image.asset('assets/images/logo.png', fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.phone_in_talk_rounded, size: 60, color: Color(0xFFFF7A00)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'THAI HOTLINE',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.black87, letterSpacing: 2.0),
            ),
            const SizedBox(height: 8),
            Text(
              'รวมเบอร์สายด่วนทั่วไทย',
              style: TextStyle(fontSize: 15, color: Colors.grey[500], fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(color: Color(0xFFFF7A00), strokeWidth: 2.5),
          ],
        ),
      ),
    );
  }
}