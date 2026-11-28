import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/section_header.dart';
import 'restaurant_screen.dart';
import 'search_screen.dart';

void openRestaurant(BuildContext context, Restaurant r, Cart cart) {
  Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => RestaurantScreen(restaurant: r, cart: cart)));
}

void showAddressPicker(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Deliver to',
    child: StatefulBuilder(builder: (c, set) {
      return Column(children: [
        for (int i = 0; i < appState.addresses.length; i++)
          SheetRow(
            icon: Icons.location_on_outlined,
            title: appState.addresses[i].label,
            subtitle: appState.addresses[i].line,
            selected: i == appState.selectedAddress,
            onTap: () {
              appState.selectedAddress = i;
              appState.changed();
              Navigator.pop(c);
            },
          ),
        SheetRow(
          icon: Icons.add_rounded,
          title: 'Add new address',
          onTap: () async {
            final label = await askText(c, 'Label (Home, Work...)', hint: 'Home');
            if (label == null || label.isEmpty || !c.mounted) return;
            final line = await askText(c, 'Address', hint: 'Street, area, city');
            if (line == null || line.isEmpty) return;
            appState.addresses.add(SavedAddress(label, line));
            appState.selectedAddress = appState.addresses.length - 1;
            appState.changed();
            if (c.mounted) Navigator.pop(c);
          },
        ),
      ]);
    }),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.cart, required this.onTab});

  final Cart cart;
  final ValueChanged<int> onTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([catalog, appState]),
      builder: (context, _) {
        final list = [for (final r in catalog.restaurants) if (_category == 'All' || r.cuisine == _category || r.categories.contains(_category)) r];
        final cats = ['All', ...catalog.categories];
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => showAddressPicker(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Row(children: [
                        Icon(Icons.location_on_rounded, size: 24, color: AppColors.orange),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Deliver to', style: AppText.small.copyWith(fontSize: 13, color: AppColors.muted)),
                              const SizedBox(height: 2),
                              Text('${appState.address?.label ?? 'Add address'} ▾', style: AppText.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ),
                  InkWell(
                    onTap: () => widget.onTab(3),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppGradients.avatar),
                      child: Center(child: Text(appState.initials, style: AppText.title.copyWith(fontSize: 15, color: Colors.white))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () => Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => SearchPage(cart: widget.cart))),
                borderRadius: BorderRadius.circular(AppRadius.button),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: AppColors.field, borderRadius: BorderRadius.circular(AppRadius.button)),
                  child: Row(children: [
                    const Icon(Icons.search_rounded, size: 20, color: AppColors.muted),
                    const SizedBox(width: 10),
                    Text('Search dishes or restaurants', style: AppText.body.copyWith(color: AppColors.muted)),
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  for (final c in cats) ...[
                    InkWell(
                      onTap: () => setState(() => _category = c),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                        decoration: BoxDecoration(
                          color: c == _category ? AppColors.ink : Colors.white,
                          border: c == _category ? null : Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(c, style: AppText.body.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: c == _category ? Colors.white : AppColors.ink)),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ]),
              ),
              if (catalog.announcement.isNotEmpty) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.orangeTint, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.orangeBorder)),
                  child: Row(children: [
                    Icon(Icons.campaign_rounded, color: AppColors.orange),
                    const SizedBox(width: 10),
                    Expanded(child: Text(catalog.announcement, style: AppText.small.copyWith(color: AppColors.ink, fontWeight: FontWeight.w600))),
                  ]),
                ),
              ],
              const SizedBox(height: 24),
              _PromoBannerView(onTap: () {
                final r = catalog.byName(catalog.promo.restaurant);
                if (r != null) openRestaurant(context, r, widget.cart);
              }),
              const SizedBox(height: 24),
              SectionHeader(
                title: _category == 'All' ? 'Popular near you' : _category,
                action: 'See all',
                onTap: () => Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => SearchPage(cart: widget.cart, showAll: true))),
              ),
              const SizedBox(height: 14),
              if (list.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Text('No restaurants in this category yet.', style: AppText.body)),
              LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  const double gap = 12;
                  final double width = (constraints.maxWidth - gap) / 2;
                  return Wrap(
                    spacing: gap,
                    runSpacing: 20,
                    children: [
                      for (final restaurant in list)
                        SizedBox(width: width, child: RestaurantCard(restaurant: restaurant, onTap: () => openRestaurant(context, restaurant, widget.cart))),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PromoBannerView extends StatelessWidget {
  const _PromoBannerView({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = catalog.promo;
    return SizedBox(
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Positioned.fill(child: BiteImage(p.image, width: double.infinity, height: double.infinity)),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [Color(0xE6000000), Color(0x80000000), Color(0x00000000)]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.label, style: AppText.label.copyWith(color: AppColors.gold, letterSpacing: 1.2)),
                  const SizedBox(height: 6),
                  Text(p.title, style: AppText.h2.copyWith(color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(p.subtitle, style: AppText.small.copyWith(fontSize: 13, color: const Color(0xCCFFFFFF))),
                  const SizedBox(height: 14),
                  InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Text(p.button, style: AppText.title.copyWith(fontSize: 14, color: AppColors.ink)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
