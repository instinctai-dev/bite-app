import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../ui/bite_ui.dart';
import '../data/models.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../widgets/dish_row.dart';
import '../widgets/primary_button.dart';
import 'checkout_screen.dart';

class RestaurantScreen extends StatefulWidget {
  const RestaurantScreen({
    super.key,
    required this.restaurant,
    required this.cart,
  });

  final Restaurant restaurant;
  final Cart cart;

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  int _tabIndex = 0;

  List<String> get _tabs => ['Popular', ...widget.restaurant.categories];

  List<Dish> get _dishes {
    final m = widget.restaurant.menu;
    if (_tabIndex == 0 || _tabIndex >= _tabs.length) return m;
    return [for (final d in m) if (d.category == _tabs[_tabIndex]) d];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListenableBuilder(
              listenable: appState,
              builder: (context, _) => _Hero(
                image: widget.restaurant.hero,
                favorite: appState.isFavorite(widget.restaurant.name),
                onBack: () => Navigator.of(context).pop(),
                onFavorite: () {
                  appState.toggleFavorite(widget.restaurant.name);
                  toast(context, appState.isFavorite(widget.restaurant.name) ? 'Saved to favourites' : 'Removed from favourites');
                },
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.sheet),
                    topRight: Radius.circular(AppRadius.sheet),
                  ),
                ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.restaurant.name,
                          style: AppText.h2.copyWith(fontSize: 26),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      _RatingPill(rating: widget.restaurant.rating),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${widget.restaurant.cuisine} · Fast food · Maadi',
                    style: AppText.small,
                  ),
                  const SizedBox(height: 20),
                  _InfoTiles(restaurant: widget.restaurant),
                  const SizedBox(height: 24),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < _tabs.length; i++) ...[
                          if (i > 0) const SizedBox(width: 20),
                          _Tab(
                            label: _tabs[i],
                            active: i == _tabIndex,
                            onTap: () => setState(() => _tabIndex = i),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Column(
                    children: [
                      for (int i = 0; i < _dishes.length; i++) ...[
                        DishRow(
                          dish: _dishes[i],
                          onAdd: () {
                            final other = widget.cart.restaurant;
                            if (other != null && other.name != widget.restaurant.name) {
                              widget.cart.clear();
                              toast(context, 'Cart switched to ${widget.restaurant.name}');
                            }
                            widget.cart.add(_dishes[i], widget.restaurant);
                            if (other == null || other.name == widget.restaurant.name) toast(context, '${_dishes[i].name} added');
                          },
                        ),
                        if (i < _dishes.length - 1) ...[
                          const SizedBox(height: 16),
                          const Divider(color: AppColors.border, height: 1),
                          const SizedBox(height: 16),
                        ],
                      ],
                    ],
                  ),
                ],
              ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
            child: ListenableBuilder(
              listenable: widget.cart,
              builder: (BuildContext context, Widget? child) {
                return PrimaryButton(
                  label: 'View cart · ${widget.cart.count} items',
                  trailing: money(widget.cart.total),
                  onTap: () => widget.cart.count == 0 ? toast(context, 'Add something to your cart first') : Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => CheckoutScreen(cart: widget.cart),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({
    required this.image,
    required this.favorite,
    required this.onBack,
    required this.onFavorite,
  });

  final String image;
  final bool favorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          Positioned.fill(
            child: BiteImage(image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleButton(
                    icon: Icons.arrow_back_rounded,
                    color: AppColors.ink,
                    onTap: onBack,
                  ),
                  _CircleButton(
                    icon: favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: favorite ? AppColors.orange : AppColors.ink,
                    onTap: onFavorite,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 22, color: color),
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.orangeTint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_rounded, size: 15, color: AppColors.orange),
              const SizedBox(width: 4),
              Text(
                rating.toStringAsFixed(1),
                style: AppText.title.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '320+',
            style: AppText.small.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _InfoTiles extends StatelessWidget {
  const _InfoTiles({required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    final String fee = restaurant.feeLabel == 'Free delivery'
        ? 'Free'
        : restaurant.feeLabel.replaceFirst(' fee', '');
    return Row(
      children: [
        _InfoTile(
          value: '${restaurant.minutes}-${restaurant.minutes + 10} min',
          label: 'Delivery',
        ),
        const SizedBox(width: 8),
        _InfoTile(value: fee, label: 'Fee'),
        const SizedBox(width: 8),
        const _InfoTile(value: 'Free', label: 'Over \$20'),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.field,
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppText.title.copyWith(fontSize: 15),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppText.small.copyWith(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              label,
              style: AppText.body.copyWith(
                fontSize: 15,
                fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                color: active ? AppColors.ink : AppColors.muted,
              ),
            ),
          ),
          Container(
            height: 3,
            width: label.length * 9.0,
            decoration: BoxDecoration(
              color: active ? AppColors.orange : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}
