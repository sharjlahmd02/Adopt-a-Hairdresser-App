import 'dart:async';
import 'package:flutter/material.dart';
import 'package:home_page/views/home.dart';

const Color primaryOrange = Color(0xFFFF7300);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final List<String> words = ["Prends.", "Prépare.", "Coupe."];
  int currentIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          currentIndex = (currentIndex + 1) % words.length;
        });
      }
    });

    // Navigate after 4 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, anim) =>
              FadeTransition(opacity: anim, child: child),
          child: Text(
            words[currentIndex],
            key: ValueKey<int>(currentIndex),
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: primaryOrange,
            ),
          ),
        ),
      ),
    );
  }
}
