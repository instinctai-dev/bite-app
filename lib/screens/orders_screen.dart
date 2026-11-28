import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';
import '../widgets/section_header.dart';
import 'checkout_screen.dart';
import 'tracking_screen.dart';

/// Puts an old order back in the cart (current prices) and opens checkout.
void reorder(BuildContext context, OrderRecord o, Cart cart) {
  final r = catalog.byName(o.restaurant);
  if (r == null) {
    toast(context, '${o.restaurant} is not available right now');
    return;
  }
  cart.clear();
  var added = 0;
  for (final i in o.items) {
    final d = r.menu.where((m) => m.name == i.name).toList();
    if (d.isEmpty) continue;
    for (var k = 0; k < i.qty; k++) {
      cart.add(d.first, r);
    }
    added++;
  }
  if (added == 0) {
    toast(context, 'These items are no longer on the menu');
    return;
  }
  Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => CheckoutScreen(cart: cart)));
}

void showOrderDetails(BuildContext context, OrderRecord o, Cart cart) {
  showBiteSheet<void>(
    context,
    title: '${o.restaurant} · #${o.id}',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(fmtDate(o.placedAt), style: AppText.small),
      const SizedBox(height: 12),
      for (final i in o.items)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [
            Expanded(child: Text('${i.qty}x ${i.name}', style: AppText.title.copyWith(fontSize: 15))),
            Text(money(i.price * i.qty), style: AppText.body),
          ]),
        ),
      const Divider(color: AppColors.border),
      Row(children: [
        const Expanded(child: Text('Total paid', style: AppText.title)),
        Text(money(o.total), style: AppText.title),
      ]),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: Pill('Reorder', onTap: () {
          Navigator.pop(context);
          reorder(context, o, cart);
        })),
      ]),
    ]),
  );
}

class OrderRow extends StatelessWidget {
  const OrderRow({super.key, required this.order, required this.cart});
  final OrderRecord order;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showOrderDetails(context, order, cart),
      child: Row(children: [
        ClipRRect(borderRadius: BorderRadius.circular(AppRadius.thumb), child: BiteImage(order.image, width: 48, height: 48)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(order.restaurant, style: AppText.title.copyWith(fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Text('${order.itemCount} item${order.itemCount == 1 ? '' : 's'} · ${money(order.total)} · ${fmtDate(order.placedAt)}', style: AppText.small, maxLines: 1, overflow: TextOverflow.ellipsis),
          ]),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => reorder(context, order, cart),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.orangeBorder), borderRadius: BorderRadius.circular(12)),
            child: Text('Reorder', style: AppText.small.copyWith(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.orange)),
          ),
        ),
      ]),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final active = appState.orders.isNotEmpty && DateTime.now().difference(appState.orders.first.placedAt).inMinutes < (catalog.byName(appState.orders.first.restaurant)?.minutes ?? 25) ? appState.orders.first : null;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Orders', style: AppText.h1),
              const SizedBox(height: 24),
              if (active != null) ...[
                InkWell(
                  onTap: () => Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => TrackingScreen(order: active))),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.orangeTint, border: Border.all(color: AppColors.orangeBorder), borderRadius: BorderRadius.circular(AppRadius.card)),
                    child: Row(children: [
                      Icon(Icons.two_wheeler_rounded, color: AppColors.orange),
                      const SizedBox(width: 12),
                      Expanded(child: Text('Order #${active.id} from ${active.restaurant} is on its way', style: AppText.title.copyWith(fontSize: 15))),
                      Text('Track', style: AppText.small.copyWith(fontWeight: FontWeight.w700, color: AppColors.orange)),
                    ]),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              const SectionHeader(title: 'Recent orders'),
              const SizedBox(height: 14),
              if (appState.orders.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Text('No orders yet. Pick something tasty!', style: AppText.body)),
              for (int i = 0; i < appState.orders.length; i++) ...[
                if (i > 0) ...[
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 16),
                ],
                OrderRow(order: appState.orders[i], cart: cart),
              ],
            ],
          ),
        );
      },
    );
  }
}
