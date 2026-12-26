import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const _servicesKey = 'urbania_bookmarked_services';
  static const _guidesKey = 'urbania_bookmarked_guides';

  Future<Set<String>> getBookmarkedServices() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_servicesKey) ?? const []).toSet();
  }

  Future<Set<String>> getBookmarkedGuides() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_guidesKey) ?? const []).toSet();
  }

  Future<bool> toggleService(String serviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_servicesKey) ?? const []).toSet();
    final added = !current.contains(serviceId);
    if (added) {
      current.add(serviceId);
    } else {
      current.remove(serviceId);
    }
    await prefs.setStringList(_servicesKey, current.toList());
    return added;
  }

  Future<bool> toggleGuide(String guideTitle) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_guidesKey) ?? const []).toSet();
    final added = !current.contains(guideTitle);
    if (added) {
      current.add(guideTitle);
    } else {
      current.remove(guideTitle);
    }
    await prefs.setStringList(_guidesKey, current.toList());
    return added;
  }
}
