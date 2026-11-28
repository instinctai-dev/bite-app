import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';
import '../widgets/primary_button.dart';
import '../widgets/qty_stepper.dart';
import 'home_screen.dart';
import 'tracking_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        titleSpacing: 8,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.ink),
        ),
        title: Text(
          'Checkout',
          style: AppText.h2.copyWith(fontSize: 24),
        ),
      ),
      body: ListenableBuilder(
        listenable: cart,
        builder: (BuildContext context, Widget? child) {
          if (cart.lines.isEmpty) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.shopping_bag_outlined, size: 56, color: AppColors.muted),
                const SizedBox(height: 12),
                const Text('Your cart is empty', style: AppText.title),
                const SizedBox(height: 16),
                Pill('Browse restaurants', onTap: () => Navigator.of(context).popUntil((r) => r.isFirst)),
              ]),
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DELIVER TO',
                  style: AppText.label.copyWith(fontSize: 11, letterSpacing: 1),
                ),
                const SizedBox(height: 10),
                const _AddressCard(),
                const SizedBox(height: 24),
                Text(
                  'YOUR ORDER',
                  style: AppText.label.copyWith(fontSize: 11, letterSpacing: 1),
                ),
                const SizedBox(height: 10),
                Column(
                  children: [
                    for (int i = 0; i < cart.lines.length; i++) ...[
                      if (i > 0) const SizedBox(height: 16),
                      _CartLineRow(line: cart.lines[i], cart: cart),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                _PromoRow(cart: cart),
                const SizedBox(height: 24),
                _Totals(cart: cart),
                const SizedBox(height: 24),
                const _PaymentCard(),
              ],
            ),
          );
        },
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
              listenable: cart,
              builder: (BuildContext context, Widget? child) {
                return PrimaryButton(
                  label: 'Place order',
                  trailing: money(cart.total),
                  onTap: () {
                    if (cart.lines.isEmpty) {
                      toast(context, 'Your cart is empty');
                      return;
                    }
                    if (appState.address == null) {
                      toast(context, 'Add a delivery address first');
                      return;
                    }
                    final r = cart.restaurant!;
                    final order = OrderRecord(
                      id: 4800 + appState.orders.length + DateTime.now().second,
                      restaurant: r.name,
                      image: r.image,
                      items: [for (final l in cart.lines) OrderItem(l.dish.name, l.dish.price, l.qty)],
                      total: cart.total,
                      placedAt: DateTime.now(),
                    );
                    appState.addOrder(order);
                    cart.clear();
                    Navigator.of(context).pushReplacement<void, void>(MaterialPageRoute<void>(builder: (_) => TrackingScreen(order: order)));
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(listenable: appState, builder: (c, _) => InkWell(onTap: () => showAddressPicker(context), borderRadius: BorderRadius.circular(AppRadius.card), child: _inner()));
  }

  Widget _inner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.orangeTint,
              borderRadius: BorderRadius.circular(AppRadius.thumb),
            ),
            child: Icon(
              Icons.location_on_rounded,
              size: 22,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appState.address?.label ?? 'Add address',
                  style: AppText.title.copyWith(fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  appState.address?.line ?? 'Tap to add a delivery address',
                  style: AppText.small,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            appState.address == null ? 'Add' : 'Change',
            style: AppText.small.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartLineRow extends StatelessWidget {
  const _CartLineRow({required this.line, required this.cart});

  final CartLine line;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final Dish dish = line.dish;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.thumb),
          child: BiteImage(dish.image,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dish.name,
                style: AppText.title.copyWith(fontSize: 15),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                money(dish.price),
                style: AppText.small,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        QtyStepper(
          qty: line.qty,
          onMinus: () => cart.remove(dish),
          onPlus: () => cart.add(dish, cart.restaurant!),
        ),
      ],
    );
  }
}

class _PromoRow extends StatelessWidget {
  const _PromoRow({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final code = await askText(context, 'Promo code', initial: cart.promoCode);
        if (code == null) return;
        cart.setPromo(code);
        if (context.mounted) toast(context, cart.promoValid ? '${code.toUpperCase()} applied' : 'That code is not valid for this order');
      },
      borderRadius: BorderRadius.circular(14),
      child: _row(),
    );
  }

  Widget _row() {
    final discount = cart.discount;
    return Stack(
      children: [
        const Positioned.fill(
          child: CustomPaint(
            painter: _DashedRoundedRectPainter(
              color: AppColors.orangeBorder,
              radius: 14,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                Icons.local_offer_outlined,
                size: 20,
                color: AppColors.orange,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  cart.promoValid ? '${cart.promoCode.toUpperCase()} applied · you save ${money(discount)}' : 'Add promo code',
                  style: AppText.small.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.orange,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.orange,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TotalRow(label: 'Subtotal', value: money(cart.subtotal)),
        const SizedBox(height: 10),
        _TotalRow(label: 'Delivery fee', value: money(cart.deliveryFee)),
        const SizedBox(height: 10),
        _TotalRow(label: 'Service fee', value: money(cart.serviceFee)),
        const SizedBox(height: 14),
        const SizedBox(
          height: 1,
          child: CustomPaint(painter: _DashedLinePainter(color: AppColors.border)),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Text(
                'Total',
                style: AppText.h2.copyWith(fontSize: 18),
              ),
            ),
            Text(
              money(cart.total),
              style: AppText.h2.copyWith(fontSize: 18),
            ),
          ],
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: AppText.small),
        ),
        Text(
          value,
          style: AppText.body.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (c, _) => InkWell(
        onTap: () => showBiteSheet<void>(
          context,
          title: 'Pay with',
          child: Column(children: [
            for (int i = 0; i < appState.payments.length; i++)
              SheetRow(
                icon: Icons.credit_card_rounded,
                title: '${appState.payments[i].brand} •••• ${appState.payments[i].last4}',
                subtitle: 'Expires ${appState.payments[i].expiry}',
                selected: i == appState.selectedPayment,
                onTap: () {
                  appState.selectedPayment = i;
                  appState.changed();
                  Navigator.pop(context);
                },
              ),
            if (appState.payments.isEmpty) const Text('Add a card in Profile > Payment methods.', style: AppText.body),
          ]),
        ),
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: _inner(),
      ),
    );
  }

  Widget _inner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F71),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                (appState.payment?.brand ?? 'CARD').toUpperCase().substring(0, (appState.payment?.brand.length ?? 4) < 4 ? (appState.payment?.brand.length ?? 4) : 4),
                style: AppText.label.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appState.payment == null ? 'No card saved' : '${appState.payment!.brand} •••• ${appState.payment!.last4}',
                  style: AppText.title.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  appState.payment == null ? 'Tap to choose' : 'Expires ${appState.payment!.expiry}',
                  style: AppText.small.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Edit',
            style: AppText.small.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedRoundedRectPainter extends CustomPainter {
  const _DashedRoundedRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ),
      );
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const double dash = 5;
    const double gap = 4;
    for (final metric in path.computeMetrics()) {
      double offset = 0;
      while (offset < metric.length) {
        final double end = (offset + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(offset, end), paint);
        offset += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 10) {
      canvas.drawLine(
        Offset(x, 0.5),
        Offset((x + 6).clamp(0.0, size.width), 0.5),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
