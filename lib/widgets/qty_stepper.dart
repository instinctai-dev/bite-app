import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class QtyStepper extends StatelessWidget {
  const QtyStepper({
    super.key,
    required this.qty,
    required this.onMinus,
    required this.onPlus,
  });

  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 34,
            height: 34,
            child: IconButton(
              onPressed: onMinus,
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.remove, size: 16, color: AppColors.ink),
            ),
          ),
          SizedBox(
            width: 30,
            child: Text(
              '$qty',
              style: AppText.body.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            width: 34,
            height: 34,
            child: IconButton(
              onPressed: onPlus,
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.add, size: 16, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
