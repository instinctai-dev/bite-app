import 'package:flutter/material.dart';

import '../state/cart.dart';
import '../widgets/bottom_nav.dart';
import 'home_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.cart});

  final Cart cart;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: IndexedStack(
          index: _index,
          children: [
            HomeScreen(cart: widget.cart),
            const SearchScreen(),
            const OrdersScreen(),
            ProfileScreen(cart: widget.cart),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        index: _index,
        onTap: (int index) => setState(() => _index = index),
      ),
    );
  }
}
