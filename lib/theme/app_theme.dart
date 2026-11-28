import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static Color orange = const Color(0xFFFF6A1A);
  static Color orangeDeep = const Color(0xFFFF4D00);
  static const Color orangeTint = Color(0xFFFFF6EE);
  static const Color orangeBorder = Color(0xFFFFD9C2);
  static const Color ink = Color(0xFF12141A);
  static const Color body = Color(0xFF6B7280);
  static const Color muted = Color(0xFF9CA3AF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color field = Color(0xFFF5F6F8);
  static const Color border = Color(0xFFEEF0F3);
  static const Color mapBg = Color(0xFFE8E5DD);
  static void applyHex(String? orangeHex, String? deepHex) {
    final o = _parse(orangeHex), d = _parse(deepHex);
    if (o != null) orange = o;
    if (d != null) orangeDeep = d;
  }

  static Color? _parse(String? h) {
    if (h == null) return null;
    final v = int.tryParse(h.replaceFirst('#', ''), radix: 16);
    return v == null ? null : Color(0xFF000000 | v);
  }

  static const Color gold = Color(0xFFF5B301);
}

class AppRadius {
  AppRadius._();
  static const double button = 16;
  static const double card = 20;
  static const double thumb = 14;
  static const double sheet = 28;
}

class AppText {
  AppText._();
  static const String family = 'Jakarta';
  static const TextStyle display = TextStyle(fontFamily: family, fontSize: 34, fontWeight: FontWeight.w800, height: 1.1, color: AppColors.ink);
  static const TextStyle h1 = TextStyle(fontFamily: family, fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.ink);
  static const TextStyle h2 = TextStyle(fontFamily: family, fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.ink);
  static const TextStyle title = TextStyle(fontFamily: family, fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink);
  static const TextStyle body = TextStyle(fontFamily: family, fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.body);
  static const TextStyle small = TextStyle(fontFamily: family, fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.body);
  static const TextStyle label = TextStyle(fontFamily: family, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8, color: AppColors.muted);
  static const TextStyle button = TextStyle(fontFamily: family, fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white);
}

class AppGradients {
  AppGradients._();
  static LinearGradient get wallet => LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.orange, AppColors.orangeDeep]);
  static LinearGradient get avatar => LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.orange, AppColors.orangeDeep]);
}

class AppShadows {
  AppShadows._();
  static BoxShadow get soft => BoxShadow(color: AppColors.orange.withValues(alpha: 0.25), blurRadius: 24, offset: const Offset(0, 8));
  static const BoxShadow card = BoxShadow(color: Color(0x0F000000), blurRadius: 18, offset: Offset(0, 6));
}

class AppTheme {
  AppTheme._();
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        fontFamily: AppText.family,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.orange).copyWith(primary: AppColors.orange, surface: Colors.white),
        splashFactory: NoSplash.splashFactory,
      );
}
