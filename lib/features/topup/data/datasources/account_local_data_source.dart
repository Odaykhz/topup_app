import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AccountLocalDataSource {
  const AccountLocalDataSource(this.prefs);
  final SharedPreferences prefs;

  static const _key = '/account';

  Future<void> save(Map<String, dynamic> json) async {
    await prefs.setString(_key, jsonEncode(json));
  }

  Map<String, dynamic>? read() {
    final saved = prefs.getString(_key);
    if (saved == null) return null;
    return jsonDecode(saved) as Map<String, dynamic>;
  }
}
