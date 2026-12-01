import 'package:shared_preferences/shared_preferences.dart';
import '../models/sampah_history.dart';

class LocalStorageService {
  static const String _historyKey = 'peduli_lingkungan_history';

  // Get all history items sorted newest first
  static Future<List<SampahHistory>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? historyJsonList = prefs.getStringList(_historyKey);
    if (historyJsonList == null || historyJsonList.isEmpty) {
      return [];
    }

    final items = historyJsonList
        .map((item) {
          try {
            return SampahHistory.fromJson(item);
          } catch (_) {
            return null;
          }
        })
        .whereType<SampahHistory>()
        .toList();

    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  // Save new history item
  static Future<void> saveHistory(SampahHistory history) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getHistory();
    // Prepend new item
    items.insert(0, history);
    
    // Save max 100 entries to prevent overflow
    final capped = items.take(100).map((e) => e.toJson()).toList();
    await prefs.setStringList(_historyKey, capped);
  }

  // Delete a specific item by ID
  static Future<void> deleteHistoryItem(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getHistory();
    items.removeWhere((item) => item.id == id);
    final jsonList = items.map((e) => e.toJson()).toList();
    await prefs.setStringList(_historyKey, jsonList);
  }

  // Clear all history
  static Future<void> clearAllHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  static Future<void> clearChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getHistory();
    items.removeWhere((item) => item.category == 'chat');
    await prefs.setStringList(_historyKey, items.map((item) => item.toJson()).toList());
  }
}
