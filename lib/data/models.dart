class Restaurant {
  const Restaurant({required this.name, required this.cuisine, required this.feeLabel, required this.image, required this.rating, required this.minutes});
  final String name, cuisine, feeLabel, image;
  final double rating;
  final int minutes;
}

class Dish {
  const Dish({required this.name, required this.description, required this.price, required this.image});
  final String name, description, image;
  final double price;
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
