import 'package:flutter/foundation.dart';

import 'mock_data.dart';
import 'models.dart';

class PromoBanner {
  const PromoBanner({this.label = 'WEEKEND DEAL', this.title = '50% off your\nfirst order', this.subtitle = 'Up to \$10 back on any restaurant', this.button = 'Order now', this.image = 'assets/img/promo_pizza.png', this.restaurant = 'Napoli Slice'});
  final String label, title, subtitle, button, image, restaurant;
}

class PromoCode {
  const PromoCode(this.percent, this.max, this.minSubtotal);
  final double percent, max, minSubtotal;
}

/// Everything the server (config/app.json on GitHub) can change without a new APK.
class Catalog extends ChangeNotifier {
  List<Restaurant> restaurants = defaultRestaurants;
  List<String> categories = defaultCategories;
  PromoBanner promo = const PromoBanner();
  String announcement = '';
  Map<String, PromoCode> codes = {'SAVE10': const PromoCode(10, 3.30, 0)};
  double serviceFee = 0.99;
  int configVersion = 0;
  int rebuildKey = 0;

  Restaurant? byName(String n) {
    for (final r in restaurants) {
      if (r.name == n) return r;
    }
    return null;
  }

  Dish? dishByName(String n) {
    for (final r in restaurants) {
      for (final d in r.menu) {
        if (d.name == n) return d;
      }
    }
    return null;
  }

  void apply(Map<String, dynamic> j) {
    final rs = j['restaurants'];
    if (rs is List && rs.isNotEmpty) {
      restaurants = [for (final r in rs) Restaurant.fromJson(Map<String, dynamic>.from(r as Map))];
    }
    final cs = j['categories'];
    if (cs is List) categories = [for (final c in cs) '$c'];
    final p = j['promo'];
    if (p is Map) {
      promo = PromoBanner(
        label: '${p['label'] ?? promo.label}',
        title: '${p['title'] ?? promo.title}',
        subtitle: '${p['subtitle'] ?? promo.subtitle}',
        button: '${p['button'] ?? promo.button}',
        image: '${p['image'] ?? promo.image}',
        restaurant: '${p['restaurant'] ?? promo.restaurant}',
      );
    }
    announcement = '${j['announcement'] ?? ''}';
    final pc = j['promoCodes'];
    if (pc is Map) {
      codes = {
        for (final e in pc.entries)
          '${e.key}'.toUpperCase(): PromoCode((e.value['percent'] as num?)?.toDouble() ?? 0, (e.value['max'] as num?)?.toDouble() ?? 999, (e.value['minSubtotal'] as num?)?.toDouble() ?? 0)
      };
    }
    serviceFee = (j['serviceFee'] as num?)?.toDouble() ?? serviceFee;
    configVersion = (j['version'] as num?)?.toInt() ?? configVersion;
    rebuildKey++;
    notifyListeners();
  }
}

final Catalog catalog = Catalog();
