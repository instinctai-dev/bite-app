import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';
import '../data/models.dart';

String money(double v) => '\$${v.toStringAsFixed(2)}';

class Cart extends ChangeNotifier {
  Cart();
  factory Cart.seeded() {
    final c = Cart();
    c.lines.addAll([CartLine(doubleSmash, 2), CartLine(truffleFries, 1), CartLine(chocoShake, 1)]);
    return c;
  }

  final List<CartLine> lines = [];

  void add(Dish d) {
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
    notifyListeners();
  }

  int get count => lines.fold(0, (s, l) => s + l.qty);
  double get subtotal => lines.fold(0.0, (s, l) => s + l.dish.price * l.qty);
  double get discount => lines.isEmpty ? 0 : (subtotal * 0.1).clamp(0, 3.30).toDouble();
  double get deliveryFee => lines.isEmpty ? 0 : 1.99;
  double get serviceFee => lines.isEmpty ? 0 : 0.99;
  double get total => subtotal + deliveryFee + serviceFee - discount;
}
