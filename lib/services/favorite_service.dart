import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoriteService {
  static const key = "favorites";

  static Future<List> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key);
    if (jsonString == null) return [];
    return jsonDecode(jsonString);
  }

  static Future<void> addFavorite(Map item) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getFavorites();
    current.add(item);
    prefs.setString(key, jsonEncode(current));
  }

  static Future<void> removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getFavorites();
    final updated = current.where((r) => r['id'] != id).toList();
    prefs.setString(key, jsonEncode(updated));
  }
}
