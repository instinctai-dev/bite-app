class Dish {
  const Dish({required this.name, required this.description, required this.price, required this.image, this.category = 'Popular'});
  final String name, description, image, category;
  final double price;

  factory Dish.fromJson(Map<String, dynamic> j) => Dish(
        name: '${j['name']}',
        description: '${j['description'] ?? ''}',
        price: (j['price'] as num).toDouble(),
        image: '${j['image'] ?? ''}',
        category: '${j['category'] ?? 'Popular'}',
      );

  @override
  bool operator ==(Object other) => other is Dish && other.name == name && other.price == price;
  @override
  int get hashCode => Object.hash(name, price);
}

class Restaurant {
  const Restaurant({
    required this.name,
    required this.cuisine,
    required this.feeLabel,
    required this.image,
    required this.rating,
    required this.minutes,
    this.hero = 'assets/img/restaurant_hero.png',
    this.deliveryFee = 0,
    this.menu = const [],
  });
  final String name, cuisine, feeLabel, image, hero;
  final double rating, deliveryFee;
  final int minutes;
  final List<Dish> menu;

  factory Restaurant.fromJson(Map<String, dynamic> j) {
    final fee = (j['deliveryFee'] as num?)?.toDouble() ?? 0;
    return Restaurant(
      name: '${j['name']}',
      cuisine: '${j['cuisine'] ?? ''}',
      feeLabel: '${j['feeLabel'] ?? (fee == 0 ? 'Free delivery' : '\$${fee.toStringAsFixed(2)} fee')}',
      image: '${j['image'] ?? ''}',
      hero: '${j['hero'] ?? 'assets/img/restaurant_hero.png'}',
      rating: (j['rating'] as num?)?.toDouble() ?? 4.5,
      minutes: (j['minutes'] as num?)?.toInt() ?? 30,
      deliveryFee: fee,
      menu: [for (final d in (j['menu'] as List? ?? const [])) Dish.fromJson(Map<String, dynamic>.from(d as Map))],
    );
  }

  List<String> get categories {
    final out = <String>[];
    for (final d in menu) {
      if (!out.contains(d.category)) out.add(d.category);
    }
    return out;
  }
}

class CartLine {
  CartLine(this.dish, this.qty);
  final Dish dish;
  int qty;
}

class OrderStep {
  const OrderStep(this.title, this.subtitle, this.time, {this.done = false, this.active = false});
  final String title, subtitle, time;
  final bool done, active;
}

class SavedAddress {
  SavedAddress(this.label, this.line);
  String label, line;
  Map<String, dynamic> toJson() => {'label': label, 'line': line};
  factory SavedAddress.fromJson(Map<String, dynamic> j) => SavedAddress('${j['label']}', '${j['line']}');
}

class PaymentMethod {
  PaymentMethod(this.brand, this.last4, this.expiry);
  String brand, last4, expiry;
  Map<String, dynamic> toJson() => {'brand': brand, 'last4': last4, 'expiry': expiry};
  factory PaymentMethod.fromJson(Map<String, dynamic> j) => PaymentMethod('${j['brand']}', '${j['last4']}', '${j['expiry']}');
}

class OrderItem {
  OrderItem(this.name, this.price, this.qty);
  final String name;
  final double price;
  final int qty;
  Map<String, dynamic> toJson() => {'name': name, 'price': price, 'qty': qty};
  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem('${j['name']}', (j['price'] as num).toDouble(), (j['qty'] as num).toInt());
}

class OrderRecord {
  OrderRecord({required this.id, required this.restaurant, required this.image, required this.items, required this.total, required this.placedAt});
  final int id;
  final String restaurant, image;
  final List<OrderItem> items;
  final double total;
  final DateTime placedAt;
  int get itemCount => items.fold(0, (s, i) => s + i.qty);
  Map<String, dynamic> toJson() => {
        'id': id,
        'restaurant': restaurant,
        'image': image,
        'items': [for (final i in items) i.toJson()],
        'total': total,
        'placedAt': placedAt.millisecondsSinceEpoch,
      };
  factory OrderRecord.fromJson(Map<String, dynamic> j) => OrderRecord(
        id: (j['id'] as num).toInt(),
        restaurant: '${j['restaurant']}',
        image: '${j['image']}',
        items: [for (final i in (j['items'] as List)) OrderItem.fromJson(Map<String, dynamic>.from(i as Map))],
        total: (j['total'] as num).toDouble(),
        placedAt: DateTime.fromMillisecondsSinceEpoch((j['placedAt'] as num).toInt()),
      );
}
