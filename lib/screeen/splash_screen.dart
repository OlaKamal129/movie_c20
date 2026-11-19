import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movie_c20/core/theme/app_colors.dart';
import 'package:movie_c20/core/theme/app_common.dart';

import 'package:movie_c20/gen/assets.gen.dart';
import 'package:movie_c20/onboarding/onboarding_screen.dart';
import 'package:movie_c20/screeen/main_shell.dart';


class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();
Future.delayed(const Duration(seconds: 2), () async {
  if (!mounted) return;

  final user = FirebaseAuth.instance.currentUser;

  if (user != null) {
    Navigator.pushReplacementNamed(context, MainShell.routeName);
  } else {
    Navigator.pushReplacementNamed(context, OnboardingScreen.routeName);
  }
});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ===== Logo Image =====
                Image.asset(
                  'assets/images/splash_logo.png',
                  width: 253,
                  height: 253,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 270),
               SizedBox(
                height:76 ,width: 180,
                
                child: Image.asset(Assets.images.route.path,)),
                

                const SizedBox(height: AppCommon.space8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
