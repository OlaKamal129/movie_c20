import 'package:flutter/material.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingContent(
      imagePath: 'assets/images/boarding0.png',
      title: 'Find Your Next\nFavorite Movie Here',
      description:
          'Get access to a huge library of movies to suit all tastes. You will surely like it.',
    );
  }
}

class _OnboardingContent extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const _OnboardingContent({
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(color: Colors.black),
        ),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color.fromRGBO(30, 30, 30, 0),
    Color.fromRGBO(18, 19, 18, 0.5),
    Color.fromRGBO(18, 19, 18, 0.91),
    Color(0xFF121312),
  ],
  stops: [0.0, 0.39, 0.675, 1.0],
),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
                const SizedBox(height: 140),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
