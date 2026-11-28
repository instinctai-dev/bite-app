import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Orders', style: AppText.h1),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Recent orders'),
          const SizedBox(height: 14),
          _orderRow(
            image: burgerBarn.image,
            name: burgerBarn.name,
            details: '2 items · \$21.40 · Nov 26',
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 16),
          _orderRow(
            image: napoliSlice.image,
            name: napoliSlice.name,
            details: '1 item · \$14.00 · Nov 21',
          ),
        ],
      ),
    );
  }

  Widget _orderRow({
    required String image,
    required String name,
    required String details,
  }) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.thumb),
          child: Image.asset(image, width: 48, height: 48, fit: BoxFit.cover),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppText.title.copyWith(fontSize: 16)),
              const SizedBox(height: 4),
              Text(details, style: AppText.small),
            ],
          ),
        ),
        const Icon(
          Icons.chevron_right_rounded,
          size: 20,
          color: AppColors.muted,
        ),
      ],
    );
  }
}
