import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/models.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';
import '../widgets/section_header.dart';
import 'home_screen.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key, required this.cart, this.showAll = false});
  final Cart cart;
  final bool showAll;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded, color: AppColors.ink), onPressed: () => Navigator.of(context).pop()),
      ),
      body: SafeArea(child: SearchScreen(cart: cart, autofocus: !showAll)),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.cart, this.autofocus = false});
  final Cart cart;
  final bool autofocus;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _c = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: catalog,
      builder: (context, _) {
        final q = _q.trim().toLowerCase();
        final rs = [for (final r in catalog.restaurants) if (q.isEmpty || r.name.toLowerCase().contains(q) || r.cuisine.toLowerCase().contains(q)) r];
        final dishes = <MapEntry<Restaurant, Dish>>[
          if (q.isNotEmpty)
            for (final r in catalog.restaurants)
              for (final d in r.menu)
                if (d.name.toLowerCase().contains(q) || d.description.toLowerCase().contains(q)) MapEntry(r, d)
        ];
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Search', style: AppText.h1),
              const SizedBox(height: 20),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(color: AppColors.field, borderRadius: BorderRadius.circular(AppRadius.button)),
                child: Row(children: [
                  const Icon(Icons.search_rounded, size: 20, color: AppColors.muted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _c,
                      autofocus: widget.autofocus,
                      onChanged: (v) => setState(() => _q = v),
                      style: AppText.body.copyWith(color: AppColors.ink),
                      decoration: InputDecoration(border: InputBorder.none, hintText: 'Search dishes or restaurants', hintStyle: AppText.body.copyWith(color: AppColors.muted)),
                    ),
                  ),
                  if (_q.isNotEmpty) InkWell(onTap: () => setState(() { _c.clear(); _q = ''; }), child: const Icon(Icons.close_rounded, size: 20, color: AppColors.muted)),
                ]),
              ),
              if (q.isEmpty) ...[
                const SizedBox(height: 16),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final c in catalog.categories)
                    ActionChip(
                      label: Text(c),
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: AppColors.border),
                      onPressed: () => setState(() { _c.text = c; _q = c; }),
                    ),
                ]),
              ],
              const SizedBox(height: 24),
              const SectionHeader(title: 'Restaurants'),
              const SizedBox(height: 14),
              if (rs.isEmpty) const Padding(padding: EdgeInsets.only(bottom: 16), child: Text('No restaurants match.', style: AppText.body)),
              for (final r in rs) ...[
                InkWell(
                  onTap: () => openRestaurant(context, r, widget.cart),
                  child: Row(children: [
                    ClipRRect(borderRadius: BorderRadius.circular(AppRadius.thumb), child: BiteImage(r.image, width: 64, height: 64)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(r.name, style: AppText.title.copyWith(fontSize: 16)),
                        const SizedBox(height: 4),
                        Text('${r.cuisine} · ${r.feeLabel} · ${r.minutes} min', style: AppText.small),
                      ]),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 20, color: AppColors.muted),
                  ]),
                ),
                const SizedBox(height: 16),
                const Divider(color: AppColors.border, height: 1),
                const SizedBox(height: 16),
              ],
              if (dishes.isNotEmpty) ...[
                const SectionHeader(title: 'Dishes'),
                const SizedBox(height: 14),
                for (final e in dishes) ...[
                  InkWell(
                    onTap: () => openRestaurant(context, e.key, widget.cart),
                    child: Row(children: [
                      ClipRRect(borderRadius: BorderRadius.circular(AppRadius.thumb), child: BiteImage(e.value.image, width: 56, height: 56)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(e.value.name, style: AppText.title.copyWith(fontSize: 15)),
                          const SizedBox(height: 2),
                          Text('${e.key.name} · ${money(e.value.price)}', style: AppText.small),
                        ]),
                      ),
                      InkWell(
                        onTap: () {
                          widget.cart.add(e.value, e.key);
                          toast(context, '${e.value.name} added');
                        },
                        child: Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.add_rounded, color: Colors.white)),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ],
          ),
        );
      },
    );
  }
}
