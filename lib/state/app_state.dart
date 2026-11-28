import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models.dart';

class AppState extends ChangeNotifier {
  String name = 'Mohamed Ghanem';
  String email = 'mohamed@example.com';
  double wallet = 42.50;
  int points = 120;
  bool pushOn = true;
  String language = 'English';
  int selectedAddress = 0;
  int selectedPayment = 0;
  final List<SavedAddress> addresses = [
    SavedAddress('Home', '24 El Nasr St, Maadi, Cairo'),
    SavedAddress('Work', '8 Road 9, Maadi, Cairo'),
    SavedAddress('Parents', '12 Gameat El Dowal St, Mohandessin, Giza'),
  ];
  final List<PaymentMethod> payments = [PaymentMethod('Visa', '4242', '09/28'), PaymentMethod('Mastercard', '4444', '03/27')];
  final List<String> favorites = [];
  final List<String> walletHistory = ['Top up · +\$50.00 · Nov 20', 'Order Burger Barn · -\$21.40 · Nov 26', 'Promo credit · +\$14.00 · Nov 1'];
  final List<OrderRecord> orders = [
    OrderRecord(id: 4790, restaurant: 'Burger Barn', image: 'assets/img/card_burger.png', items: [OrderItem('Double Smash Burger', 11.50, 1), OrderItem('Crispy Chicken Burger', 9.90, 1)], total: 21.40, placedAt: DateTime(2026, 11, 26, 20, 40)),
    OrderRecord(id: 4755, restaurant: 'Napoli Slice', image: 'assets/img/card_pizza.png', items: [OrderItem('Margherita Pizza', 14.00, 1)], total: 14.00, placedAt: DateTime(2026, 11, 21, 21, 5)),
  ];

  SavedAddress? get address => addresses.isEmpty ? null : addresses[selectedAddress.clamp(0, addresses.length - 1)];
  PaymentMethod? get payment => payments.isEmpty ? null : payments[selectedPayment.clamp(0, payments.length - 1)];
  String get initials {
    final p = name.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (p.isEmpty) return 'B';
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }

  bool isFavorite(String r) => favorites.contains(r);
  void toggleFavorite(String r) {
    favorites.contains(r) ? favorites.remove(r) : favorites.add(r);
    changed();
  }

  void changed() {
    notifyListeners();
    _save();
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('app_state', jsonEncode({
      'name': name, 'email': email, 'wallet': wallet, 'points': points, 'pushOn': pushOn, 'language': language,
      'selectedAddress': selectedAddress, 'selectedPayment': selectedPayment,
      'addresses': [for (final a in addresses) a.toJson()],
      'payments': [for (final a in payments) a.toJson()],
      'favorites': favorites, 'walletHistory': walletHistory,
      'orders': [for (final o in orders) o.toJson()],
    }));
  }

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString('app_state');
      if (raw == null) return;
      final j = jsonDecode(raw) as Map<String, dynamic>;
      name = '${j['name']}';
      email = '${j['email']}';
      wallet = (j['wallet'] as num).toDouble();
      points = (j['points'] as num).toInt();
      pushOn = j['pushOn'] == true;
      language = '${j['language']}';
      selectedAddress = (j['selectedAddress'] as num).toInt();
      selectedPayment = (j['selectedPayment'] as num).toInt();
      addresses..clear()..addAll([for (final a in j['addresses'] as List) SavedAddress.fromJson(Map<String, dynamic>.from(a as Map))]);
      payments..clear()..addAll([for (final a in j['payments'] as List) PaymentMethod.fromJson(Map<String, dynamic>.from(a as Map))]);
      favorites..clear()..addAll([for (final a in j['favorites'] as List) '$a']);
      walletHistory..clear()..addAll([for (final a in j['walletHistory'] as List) '$a']);
      orders..clear()..addAll([for (final a in j['orders'] as List) OrderRecord.fromJson(Map<String, dynamic>.from(a as Map))]);
      notifyListeners();
    } catch (_) {}
  }

  void addOrder(OrderRecord o) {
    orders.insert(0, o);
    points += o.total.round();
    changed();
  }
}

final AppState appState = AppState();
