import 'package:flutter/material.dart';

import 'screens/onboarding_screen.dart';
import 'state/cart.dart';
import 'theme/app_theme.dart';

final Cart appCart = Cart.seeded();

class BiteApp extends StatelessWidget {
  const BiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bite',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const OnboardingScreen(),
    );
  }
}
