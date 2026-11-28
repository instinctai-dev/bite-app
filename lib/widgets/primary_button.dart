import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.trailing,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onTap;
  final String? trailing;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final bool canTap = enabled && onTap != null;
    final Color textColor = enabled ? Colors.white : AppColors.muted;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: enabled ? AppColors.orange : AppColors.field,
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canTap ? onTap : null,
            borderRadius: BorderRadius.circular(AppRadius.button),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: AppText.button.copyWith(color: textColor),
                      textAlign: trailing == null ? TextAlign.center : TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: 8),
                    Text(
                      trailing!,
                      style: AppText.button.copyWith(color: textColor),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
