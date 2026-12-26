import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static const _readIdsKey = 'urbania_read_notifications';

  Future<Set<String>> getReadIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_readIdsKey) ?? const []).toSet();
  }

  Future<void> saveReadIds(Set<String> readIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_readIdsKey, readIds.toList());
  }
}
