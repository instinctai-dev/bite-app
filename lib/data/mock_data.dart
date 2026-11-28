import 'models.dart';

/// Bundled defaults. The live app replaces these with config/app.json from GitHub (see remote/remote_config.dart).
const _smash = Dish(name: 'Double Smash Burger', description: 'Two beef patties, cheddar, pickles, house sauce', price: 11.50, image: 'assets/img/dish_smash.png', category: 'Burgers');
const _chicken = Dish(name: 'Crispy Chicken Burger', description: 'Buttermilk chicken, slaw, spicy mayo', price: 9.90, image: 'assets/img/dish_chicken.png', category: 'Burgers');
const _fries = Dish(name: 'Truffle Loaded Fries', description: 'Parmesan, herbs, truffle aioli', price: 5.50, image: 'assets/img/dish_fries.png', category: 'Sides');
const _shake = Dish(name: 'Chocolate Shake', description: 'Thick shake, dark chocolate, whipped cream', price: 4.75, image: 'assets/img/dish_shake.png', category: 'Drinks');

const burgerBarn = Restaurant(name: 'Burger Barn', cuisine: 'Burgers', feeLabel: r'$1.99 fee', deliveryFee: 1.99, image: 'assets/img/card_burger.png', rating: 4.8, minutes: 25, menu: [_smash, _chicken, _fries, _shake]);
const napoliSlice = Restaurant(name: 'Napoli Slice', cuisine: 'Pizza', feeLabel: 'Free delivery', image: 'assets/img/card_pizza.png', hero: 'assets/img/card_pizza.png', rating: 4.7, minutes: 30, menu: [
  Dish(name: 'Margherita Pizza', description: 'San Marzano tomato, mozzarella, basil', price: 14.00, image: 'assets/img/card_pizza.png', category: 'Pizza'),
  Dish(name: 'Pepperoni Pizza', description: 'Spicy pepperoni, mozzarella, oregano', price: 16.50, image: 'assets/img/promo_pizza.png', category: 'Pizza'),
  _fries,
  _shake,
]);
const sushiZen = Restaurant(name: 'Sushi Zen', cuisine: 'Japanese', feeLabel: r'$2.49 fee', deliveryFee: 2.49, image: 'assets/img/card_sushi.png', hero: 'assets/img/card_sushi.png', rating: 4.9, minutes: 20, menu: [
  Dish(name: 'Salmon Nigiri (8 pcs)', description: 'Fresh salmon over seasoned rice', price: 13.00, image: 'assets/img/card_sushi.png', category: 'Sushi'),
  Dish(name: 'Dragon Roll', description: 'Eel, avocado, cucumber, tobiko', price: 12.50, image: 'assets/img/card_sushi.png', category: 'Sushi'),
  Dish(name: 'Miso Soup', description: 'Tofu, wakame, spring onion', price: 3.50, image: 'assets/img/card_sushi.png', category: 'Sides'),
]);
const greenBowl = Restaurant(name: 'Green Bowl', cuisine: 'Healthy', feeLabel: 'Free delivery', image: 'assets/img/card_salad.png', hero: 'assets/img/card_salad.png', rating: 4.6, minutes: 15, menu: [
  Dish(name: 'Chicken Power Bowl', description: 'Grilled chicken, quinoa, avocado, greens', price: 10.90, image: 'assets/img/card_salad.png', category: 'Bowls'),
  Dish(name: 'Falafel Salad', description: 'Crispy falafel, tahini, cucumber, tomato', price: 8.50, image: 'assets/img/card_salad.png', category: 'Bowls'),
  Dish(name: 'Fresh Orange Juice', description: 'Squeezed to order', price: 3.25, image: 'assets/img/card_salad.png', category: 'Drinks'),
]);

const defaultRestaurants = [burgerBarn, napoliSlice, sushiZen, greenBowl];
const defaultCategories = ['Burgers', 'Pizza', 'Sushi', 'Healthy'];

const orderSteps = [
  OrderStep('Order confirmed', 'Burger Barn · 9:12 PM', '9:12', done: true),
  OrderStep('Food ready', 'Packed and handed to Omar', '9:26', done: true),
  OrderStep('On the way', '2.1 km left · 12 min', 'now', active: true),
  OrderStep('Delivered', 'Estimated 9:48 PM', '9:48'),
];
