import 'package:flutter/material.dart';

import 'data/mock_data.dart';
import 'screens/checkout_screen.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/restaurant_screen.dart';
import 'screens/tracking_screen.dart';
import 'state/cart.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const BiteApp());
}

final Cart appCart = Cart.seeded();

class BiteApp extends StatelessWidget {
  const BiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bite',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: _initial(),
    );
  }
}

/// Debug helper: `--dart-define=SCREEN=home|restaurant|checkout|tracking|profile`
/// opens a screen directly (used for screenshots). Defaults to onboarding.
Widget _initial() {
  switch (const String.fromEnvironment('SCREEN')) {
    case 'home':
      return MainShell(cart: appCart);
    case 'restaurant':
      return RestaurantScreen(restaurant: burgerBarn, cart: appCart);
    case 'checkout':
      return CheckoutScreen(cart: appCart);
    case 'tracking':
      return const TrackingScreen();
    case 'profile':
      return ProfileScreen(cart: appCart);
    default:
      return const OnboardingScreen();
  }
}
