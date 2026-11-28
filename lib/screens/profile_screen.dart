import 'package:flutter/material.dart';

import '../data/models.dart';
import '../remote/remote_config.dart';
import '../remote/updater.dart';
import '../state/app_state.dart';
import '../state/cart.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';
import '../widgets/section_header.dart';
import 'onboarding_screen.dart';
import 'orders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.cart, this.onTab});

  final Cart cart;
  final ValueChanged<int>? onTab;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(listenable: appState, builder: (context, _) => _body(context));
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Profile', style: AppText.h1)),
              InkWell(
                onTap: () => _settings(context),
                borderRadius: BorderRadius.circular(AppRadius.thumb),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.field,
                    borderRadius: BorderRadius.circular(AppRadius.thumb),
                  ),
                  child: const Icon(
                    Icons.settings_outlined,
                    size: 22,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradients.avatar,
                ),
                child: Center(
                  child: Text(
                    appState.initials,
                    style: AppText.h1.copyWith(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appState.name,
                      style: AppText.title.copyWith(fontSize: 20),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      appState.email,
                      style: AppText.small,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _editProfile(context),
                      child: Text(
                        'Edit',
                        style: AppText.small.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                _Stat(value: '${appState.orders.length}', label: 'Orders'),
                Container(width: 1, height: 40, color: AppColors.border),
                _Stat(value: '${appState.addresses.length}', label: 'Addresses'),
                Container(width: 1, height: 40, color: AppColors.border),
                _Stat(value: '${appState.points}', label: 'Points'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const _WalletCard(),
          const SizedBox(height: 24),
          SectionHeader(title: 'Recent orders', action: 'See all', onTap: () => onTab?.call(2)),
          const SizedBox(height: 14),
          if (appState.orders.isEmpty) const Text('No orders yet.', style: AppText.body),
          for (int i = 0; i < appState.orders.length && i < 2; i++) ...[
            if (i > 0) ...[
              const SizedBox(height: 16),
              const Divider(color: AppColors.border, height: 1),
              const SizedBox(height: 16),
            ],
            OrderRow(order: appState.orders[i], cart: cart),
          ],
          const SizedBox(height: 24),
          const Text('Settings', style: AppText.title),
          const SizedBox(height: 12),
          _SettingsRow(icon: Icons.location_on_outlined, label: 'Saved addresses', onTap: () => _addresses(context)),
          const Divider(color: AppColors.border, height: 1),
          _SettingsRow(icon: Icons.credit_card_outlined, label: 'Payment methods', onTap: () => _payments(context)),
          const Divider(color: AppColors.border, height: 1),
          _SettingsRow(icon: Icons.help_outline_rounded, label: 'Help & support', onTap: () => _help(context)),
          const Divider(color: AppColors.border, height: 1),
          _SettingsRow(icon: Icons.logout_rounded, label: 'Log out', onTap: () => _logout(context)),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppText.h1.copyWith(fontSize: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppText.small.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 168,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(gradient: AppGradients.wallet),
            ),
          ),
          Positioned(
            top: -70,
            right: -50,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'BITE WALLET',
                    style: AppText.label.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                      color: const Color(0xB3FFFFFF),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    money(appState.wallet),
                    style: AppText.display.copyWith(
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _WalletButton(label: 'Top up', onTap: () => _topUp(context)),
                      const SizedBox(width: 12),
                      _WalletButton(label: 'History', onTap: () => _history(context)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _WalletButton extends StatelessWidget {
  const _WalletButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: AppText.small.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.field,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.ink),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppText.title.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: AppColors.muted,
          ),
        ],
      ),
    ),
    );
  }
}


Future<void> _editProfile(BuildContext context) async {
  final n = await askText(context, 'Your name', initial: appState.name);
  if (n != null && n.isNotEmpty) appState.name = n;
  if (!context.mounted) return;
  final e = await askText(context, 'Your email', initial: appState.email, type: TextInputType.emailAddress);
  if (e != null && e.contains('@')) appState.email = e;
  appState.changed();
}

void _settings(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Settings',
    child: StatefulBuilder(builder: (c, set) {
      return Column(children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          activeThumbColor: AppColors.orange,
          title: Text('Order notifications', style: AppText.title.copyWith(fontSize: 15)),
          value: appState.pushOn,
          onChanged: (v) {
            appState.pushOn = v;
            appState.changed();
            set(() {});
          },
        ),
        SheetRow(
          icon: Icons.system_update_rounded,
          title: 'Check for updates',
          subtitle: kBuildNumber == 0 ? 'Version 1.1 (dev build)' : 'Version 1.1 · build $kBuildNumber',
          onTap: () async {
            Navigator.pop(c);
            toast(context, 'Refreshing menus and checking for a new version...');
            await RemoteConfig.refresh();
            if (context.mounted) await Updater.check(context);
          },
        ),
        SheetRow(
          icon: Icons.delete_outline_rounded,
          title: 'Reset app data',
          subtitle: 'Clears saved orders, addresses and favourites on this phone',
          onTap: () async {
            appState
              ..orders.clear()
              ..favorites.clear()
              ..wallet = 0
              ..points = 0
              ..walletHistory.clear();
            appState.changed();
            if (c.mounted) Navigator.pop(c);
            if (context.mounted) toast(context, 'App data cleared');
          },
        ),
      ]);
    }),
  );
}

void _topUp(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Top up wallet',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Choose an amount. This is a demo wallet: no real money moves yet.', style: AppText.small),
      const SizedBox(height: 14),
      Wrap(spacing: 10, runSpacing: 10, children: [
        for (final a in [10, 25, 50, 100])
          Pill('+\$$a', onTap: () {
            appState.wallet += a;
            appState.walletHistory.insert(0, 'Top up · +\$${a.toStringAsFixed(2)} · ${fmtDate(DateTime.now())}');
            appState.changed();
            Navigator.pop(context);
            toast(context, 'Added \$$a to your wallet');
          }),
      ]),
    ]),
  );
}

void _history(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Wallet history',
    child: Column(children: [
      if (appState.walletHistory.isEmpty) const Text('No transactions yet.', style: AppText.body),
      for (final h in appState.walletHistory) SheetRow(icon: Icons.receipt_long_outlined, title: h),
    ]),
  );
}

void _addresses(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Saved addresses',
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
              set(() {});
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.muted),
              onPressed: () {
                appState.addresses.removeAt(i);
                appState.selectedAddress = 0;
                appState.changed();
                set(() {});
              },
            ),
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
            appState.changed();
            set(() {});
          },
        ),
      ]);
    }),
  );
}

void _payments(BuildContext context) {
  showBiteSheet<void>(
    context,
    title: 'Payment methods',
    child: StatefulBuilder(builder: (c, set) {
      return Column(children: [
        for (int i = 0; i < appState.payments.length; i++)
          SheetRow(
            icon: Icons.credit_card_rounded,
            title: '${appState.payments[i].brand} •••• ${appState.payments[i].last4}',
            subtitle: 'Expires ${appState.payments[i].expiry}',
            selected: i == appState.selectedPayment,
            onTap: () {
              appState.selectedPayment = i;
              appState.changed();
              set(() {});
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.muted),
              onPressed: () {
                appState.payments.removeAt(i);
                appState.selectedPayment = 0;
                appState.changed();
                set(() {});
              },
            ),
          ),
        SheetRow(
          icon: Icons.add_rounded,
          title: 'Add card',
          subtitle: 'Brand, last 4 digits and expiry only',
          onTap: () async {
            final brand = await askText(c, 'Card brand', hint: 'Visa');
            if (brand == null || brand.isEmpty || !c.mounted) return;
            final last4 = await askText(c, 'Last 4 digits', hint: '1234', type: TextInputType.number);
            if (last4 == null || last4.length != 4 || !c.mounted) return;
            final exp = await askText(c, 'Expiry (MM/YY)', hint: '09/28');
            if (exp == null || exp.isEmpty) return;
            appState.payments.add(PaymentMethod(brand, last4, exp));
            appState.changed();
            set(() {});
          },
        ),
      ]);
    }),
  );
}

void _help(BuildContext context) {
  const faq = {
    'Where is my order?': 'Open the Orders tab and tap the active order banner to track your rider live.',
    'How do I change my address?': 'Tap the address at the top of Home, or Profile > Saved addresses.',
    'How do I use a promo code?': 'At checkout tap the promo row and enter a code such as SAVE10.',
    'How do I get app updates?': 'Menus, prices and banners update by themselves. When a new version is ready the app offers to download it.',
  };
  showBiteSheet<void>(
    context,
    title: 'Help & support',
    child: Column(children: [
      for (final e in faq.entries)
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          shape: const Border(),
          collapsedShape: const Border(),
          title: Text(e.key, style: AppText.title.copyWith(fontSize: 15)),
          children: [Align(alignment: Alignment.centerLeft, child: Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(e.value, style: AppText.body)))],
        ),
    ]),
  );
}

void _logout(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil<void>(MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()), (r) => false);
}
