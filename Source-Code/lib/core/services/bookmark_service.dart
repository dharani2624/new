import '../database/app_database.dart';

class BookmarkService {
  static const _serviceType = 'service';
  static const _guideType = 'guide';
  final AppDatabase _db = AppDatabase.instance;

  Future<Set<String>> getBookmarkedServices() async {
    final keys = await _db.getBookmarkKeys(_serviceType);
    return keys.toSet();
  }

  Future<Set<String>> getBookmarkedGuides() async {
    final keys = await _db.getBookmarkKeys(_guideType);
    return keys.toSet();
  }

  Future<bool> toggleService(String serviceId) async {
    final exists = await _db.hasBookmark(_serviceType, serviceId);
    if (exists) {
      await _db.removeBookmark(_serviceType, serviceId);
      return false;
    } else {
      await _db.addBookmark(_serviceType, serviceId);
      return true;
    }
  }

  Future<bool> toggleGuide(String guideTitle) async {
    final exists = await _db.hasBookmark(_guideType, guideTitle);
    if (exists) {
      await _db.removeBookmark(_guideType, guideTitle);
      return false;
    } else {
      await _db.addBookmark(_guideType, guideTitle);
      return true;
    }
  }
}
