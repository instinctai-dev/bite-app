import 'package:flutter/foundation.dart';

import '../data/catalog.dart';
import '../data/models.dart';

String money(double v) => '\$${v.toStringAsFixed(2)}';

class Cart extends ChangeNotifier {
  Cart();

  final List<CartLine> lines = [];
  Restaurant? restaurant;
  String promoCode = 'SAVE10';

  void add(Dish d, Restaurant from) {
    if (restaurant != null && restaurant!.name != from.name) {
      lines.clear();
    }
    restaurant = from;
    final i = lines.indexWhere((l) => l.dish == d);
    if (i >= 0) {
      lines[i].qty++;
    } else {
      lines.add(CartLine(d, 1));
    }
    notifyListeners();
  }

  void remove(Dish d) {
    final i = lines.indexWhere((l) => l.dish == d);
    if (i < 0) return;
    lines[i].qty--;
    if (lines[i].qty <= 0) lines.removeAt(i);
    if (lines.isEmpty) restaurant = null;
    notifyListeners();
  }

  void clear() {
    lines.clear();
    restaurant = null;
    notifyListeners();
  }

  void setPromo(String code) {
    promoCode = code;
    notifyListeners();
  }

  int get count => lines.fold(0, (s, l) => s + l.qty);
  double get subtotal => lines.fold(0.0, (s, l) => s + l.dish.price * l.qty);
  PromoCode? get _promo => catalog.codes[promoCode.toUpperCase()];
  bool get promoValid => _promo != null && subtotal >= _promo!.minSubtotal && lines.isNotEmpty;
  double get discount {
    if (!promoValid) return 0;
    final p = _promo!;
    return (subtotal * p.percent / 100).clamp(0, p.max).toDouble();
  }

  double get deliveryFee => lines.isEmpty ? 0 : (restaurant?.deliveryFee ?? 0);
  double get serviceFee => lines.isEmpty ? 0 : catalog.serviceFee;
  double get total => subtotal + deliveryFee + serviceFee - discount;
}
