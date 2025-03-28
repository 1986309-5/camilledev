import 'dart:async';
import 'package:flutter/material.dart';
import 'package:camille_teste_1/app/galery/screens/characters_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer(const Duration(seconds: 5), () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const CharactersScreen(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                var fadeAnimation = animation.drive(
                  Tween(begin: 0.0, end: 1.0).chain(
                    CurveTween(curve: Curves.easeInOut),
                  ),
                );
                return FadeTransition(opacity: fadeAnimation, child: child);
              },
              transitionDuration: const Duration(seconds: 1),
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.5, end: 1.0),
          duration: const Duration(seconds: 5),
          curve: Curves.easeOut,
          builder: (context, scale, child) {
            return Transform.scale(
              scale: scale,
              child: Image.asset(
                'assets/images/logotipo.jpg',
                width: 300,
                height: 300,
              ),
            );
          },
        ),
      ),
    );
  }
}
