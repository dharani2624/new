import 'package:shared_preferences/shared_preferences.dart';

class ChecklistService {
  static String _keyForService(String serviceId) =>
      'urbania_checklist_$serviceId';

  Future<Set<int>> getCompletedIndices(String serviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_keyForService(serviceId)) ?? const [];
    return saved.map(int.tryParse).whereType<int>().toSet();
  }

  Future<void> saveCompletedIndices(
    String serviceId,
    Set<int> indices,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final sorted = indices.toList()..sort();
    await prefs.setStringList(
      _keyForService(serviceId),
      sorted.map((i) => i.toString()).toList(),
    );
  }
}
