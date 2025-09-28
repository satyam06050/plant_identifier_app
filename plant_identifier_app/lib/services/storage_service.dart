import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static const String _myPlantsKey = 'my_plants';
  static const String _bookmarksKey = 'bookmarked_blogs';
  static const String _userPrefsKey = 'user_preferences';

  static Future<void> saveMyPlants(List<Map<String, dynamic>> plants) async {
    final prefs = await SharedPreferences.getInstance();
    final plantsJson = json.encode(plants);
    await prefs.setString(_myPlantsKey, plantsJson);
  }

  static Future<List<Map<String, dynamic>>> getMyPlants() async {
    final prefs = await SharedPreferences.getInstance();
    final plantsJson = prefs.getString(_myPlantsKey);
    if (plantsJson != null) {
      final List<dynamic> decoded = json.decode(plantsJson);
      return decoded.cast<Map<String, dynamic>>();
    }
    return [];
  }

  static Future<void> saveBookmarks(List<String> bookmarks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, bookmarks);
  }

  static Future<List<String>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_bookmarksKey) ?? [];
  }

  static Future<void> saveUserPreferences(Map<String, dynamic> preferences) async {
    final prefs = await SharedPreferences.getInstance();
    final prefsJson = json.encode(preferences);
    await prefs.setString(_userPrefsKey, prefsJson);
  }

  static Future<Map<String, dynamic>> getUserPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final prefsJson = prefs.getString(_userPrefsKey);
    if (prefsJson != null) {
      return json.decode(prefsJson);
    }
    return {};
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}