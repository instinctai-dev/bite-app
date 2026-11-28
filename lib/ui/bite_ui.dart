import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BiteImage extends StatelessWidget {
  const BiteImage(this.src, {super.key, this.width, this.height, this.fit = BoxFit.cover});
  final String src;
  final double? width, height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final fallback = Container(width: width, height: height, color: AppColors.field, child: const Icon(Icons.restaurant_rounded, color: AppColors.muted));
    if (src.startsWith('http')) {
      return Image.network(src, width: width, height: height, fit: fit, errorBuilder: (_, _, _) => fallback, loadingBuilder: (c, child, p) => p == null ? child : Container(width: width, height: height, color: AppColors.field));
    }
    return Image.asset(src, width: width, height: height, fit: fit, errorBuilder: (_, _, _) => fallback);
  }
}

void toast(BuildContext context, String msg) {
  final m = ScaffoldMessenger.maybeOf(context);
  m?.hideCurrentSnackBar();
  m?.showSnackBar(SnackBar(
    content: Text(msg, style: AppText.body.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
    behavior: SnackBarBehavior.floating,
    backgroundColor: AppColors.ink,
    duration: const Duration(seconds: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  ));
}

Future<T?> showBiteSheet<T>(BuildContext context, {required String title, required Widget child}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet))),
    builder: (c) => Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.of(c).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text(title, style: AppText.h2.copyWith(fontSize: 22)),
          const SizedBox(height: 14),
          child,
        ]),
      ),
    ),
  );
}

class SheetRow extends StatelessWidget {
  const SheetRow({super.key, required this.icon, required this.title, this.subtitle, this.selected = false, this.onTap, this.trailing});
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: selected ? AppColors.orangeTint : AppColors.field, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 20, color: selected ? AppColors.orange : AppColors.ink),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppText.title.copyWith(fontSize: 15)),
              if (subtitle != null) Padding(padding: const EdgeInsets.only(top: 2), child: Text(subtitle!, style: AppText.small)),
            ]),
          ),
          trailing ?? (selected ? Icon(Icons.check_circle_rounded, color: AppColors.orange) : const SizedBox.shrink()),
        ]),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill(this.label, {super.key, required this.onTap, this.filled = true});
  final String label;
  final VoidCallback onTap;
  final bool filled;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 48,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(color: filled ? AppColors.orange : Colors.white, border: filled ? null : Border.all(color: AppColors.orangeBorder), borderRadius: BorderRadius.circular(14)),
        child: Text(label, style: AppText.title.copyWith(fontSize: 15, color: filled ? Colors.white : AppColors.orange)),
      ),
    );
  }
}

String fmtDate(DateTime d) {
  const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return '${m[d.month - 1]} ${d.day}';
}

Future<String?> askText(BuildContext context, String title, {String initial = '', String hint = '', TextInputType type = TextInputType.text}) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (d) => AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      title: Text(title, style: AppText.title),
      content: TextField(controller: c, autofocus: true, keyboardType: type, decoration: InputDecoration(hintText: hint)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(d, c.text.trim()), child: Text('Save', style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700))),
      ],
    ),
  );
}
