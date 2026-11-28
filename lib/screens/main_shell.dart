import 'package:flutter/material.dart';

import '../remote/updater.dart';
import '../state/cart.dart';
import '../widgets/bottom_nav.dart';
import 'home_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.cart, this.initialIndex = 0});

  final Cart cart;
  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  void _go(int i) => setState(() => _index = i);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => Updater.check(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: IndexedStack(
          index: _index,
          children: [
            HomeScreen(cart: widget.cart, onTab: _go),
            SearchScreen(cart: widget.cart),
            OrdersScreen(cart: widget.cart),
            ProfileScreen(cart: widget.cart, onTab: _go),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(index: _index, onTap: _go),
    );
  }
}
