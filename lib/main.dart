import 'package:flutter/material.dart';

import 'data/catalog.dart';
import 'data/mock_data.dart';
import 'remote/remote_config.dart';
import 'screens/checkout_screen.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/restaurant_screen.dart';
import 'screens/tracking_screen.dart';
import 'state/app_state.dart';
import 'state/cart.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await appState.load();
  await RemoteConfig.loadCached();
  runApp(const BiteApp());
  RemoteConfig.refresh();
}

final Cart appCart = Cart();

class BiteApp extends StatelessWidget {
  const BiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: catalog,
      builder: (context, _) => MaterialApp(
        title: 'Bite',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: KeyedSubtree(key: ValueKey<int>(catalog.rebuildKey), child: _initial()),
      ),
    );
  }
}

/// Debug helper: `--dart-define=SCREEN=home|restaurant|checkout|tracking|profile` opens a screen directly
/// (used for screenshots); `--dart-define=SEED=1` pre-fills the cart. Defaults to onboarding.
Widget _initial() {
  if (const String.fromEnvironment('SEED') == '1' && appCart.lines.isEmpty) {
    appCart.add(burgerBarn.menu[0], burgerBarn);
    appCart.add(burgerBarn.menu[0], burgerBarn);
    appCart.add(burgerBarn.menu[2], burgerBarn);
    appCart.add(burgerBarn.menu[3], burgerBarn);
  }
  switch (const String.fromEnvironment('SCREEN')) {
    case 'home':
      return MainShell(cart: appCart);
    case 'orders':
      return MainShell(cart: appCart, initialIndex: 2);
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
