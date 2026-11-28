import 'models.dart';

const burgerBarn = Restaurant(name: 'Burger Barn', cuisine: 'Burgers', feeLabel: r'$1.99 fee', image: 'assets/img/card_burger.png', rating: 4.8, minutes: 25);
const napoliSlice = Restaurant(name: 'Napoli Slice', cuisine: 'Pizza', feeLabel: 'Free delivery', image: 'assets/img/card_pizza.png', rating: 4.7, minutes: 30);
const sushiZen = Restaurant(name: 'Sushi Zen', cuisine: 'Japanese', feeLabel: r'$2.49 fee', image: 'assets/img/card_sushi.png', rating: 4.9, minutes: 20);
const greenBowl = Restaurant(name: 'Green Bowl', cuisine: 'Healthy', feeLabel: 'Free delivery', image: 'assets/img/card_salad.png', rating: 4.6, minutes: 15);
const restaurants = [burgerBarn, napoliSlice, sushiZen, greenBowl];

const doubleSmash = Dish(name: 'Double Smash Burger', description: 'Two beef patties, cheddar, pickles, house sauce', price: 11.50, image: 'assets/img/dish_smash.png');
const crispyChicken = Dish(name: 'Crispy Chicken Burger', description: 'Buttermilk chicken, slaw, spicy mayo', price: 9.90, image: 'assets/img/dish_chicken.png');
const truffleFries = Dish(name: 'Truffle Loaded Fries', description: 'Parmesan, herbs, truffle aioli', price: 5.50, image: 'assets/img/dish_fries.png');
const chocoShake = Dish(name: 'Chocolate Shake', description: 'Thick shake, dark chocolate, whipped cream', price: 4.75, image: 'assets/img/dish_shake.png');
const menuDishes = [doubleSmash, crispyChicken, truffleFries, chocoShake];

const categories = ['Burgers', 'Pizza', 'Sushi', 'Healthy'];

const orderSteps = [
  OrderStep('Order confirmed', 'Burger Barn · 9:12 PM', '9:12', done: true),
  OrderStep('Food ready', 'Packed and handed to Omar', '9:26', done: true),
  OrderStep('On the way', '2.1 km left · 12 min', 'now', active: true),
  OrderStep('Delivered', 'Estimated 9:48 PM', '9:48'),
];
