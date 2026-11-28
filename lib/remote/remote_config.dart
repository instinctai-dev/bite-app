import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../data/catalog.dart';
import '../theme/app_theme.dart';

const String kRepo = 'instinctai-dev/bite-app';
const String kConfigUrl = 'https://raw.githubusercontent.com/$kRepo/main/config/app.json';

void _apply(Map<String, dynamic> j) {
  final c = j['colors'];
  if (c is Map) AppColors.applyHex('${c['orange'] ?? ''}', '${c['orangeDeep'] ?? ''}');
  catalog.apply(j);
}

/// Loads the last good config from disk (instant), then refreshes from GitHub.
class RemoteConfig {
  static Future<void> loadCached() async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString('remote_config');
      if (raw != null) _apply(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {}
  }

  static Future<void> refresh() async {
    try {
      final r = await http.get(Uri.parse('$kConfigUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 60000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final j = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
      _apply(j);
      final p = await SharedPreferences.getInstance();
      await p.setString('remote_config', r.body);
    } catch (_) {}
  }
}
