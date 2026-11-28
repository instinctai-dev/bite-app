import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import 'remote_config.dart';

/// Build number baked in by CI (dart-define BUILD_NUMBER, the workflow run number).
const int kBuildNumber = int.fromEnvironment('BUILD_NUMBER', defaultValue: 0);

class Updater {
  static bool _asked = false;

  static Future<void> check(BuildContext context) async {
    if (_asked || kBuildNumber == 0) return;
    try {
      final r = await http.get(Uri.parse('https://api.github.com/repos/$kRepo/releases/latest'), headers: {'Accept': 'application/vnd.github+json'}).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final j = jsonDecode(r.body) as Map<String, dynamic>;
      final tag = '${j['tag_name']}';
      final latest = int.tryParse(tag.split('.').last) ?? 0;
      if (latest <= kBuildNumber) return;
      String? apk;
      for (final a in (j['assets'] as List? ?? const [])) {
        if ('${a['name']}'.endsWith('.apk')) apk = '${a['browser_download_url']}';
      }
      if (apk == null || !context.mounted) return;
      _asked = true;
      final url = apk;
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: const Text('Update available', style: AppText.title),
          content: Text('A new version of Bite ($tag) is ready. Download it and tap the file to install over the current app. Your data stays.', style: AppText.body),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c), child: const Text('Later')),
            TextButton(
              onPressed: () {
                launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                Navigator.pop(c);
              },
              child: Text('Update', style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );
    } catch (_) {}
  }
}
