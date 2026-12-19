import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _storageKey = 'gottes_wort_favorites';

  static Future<List<Map<String, dynamic>>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_storageKey) ?? [];

    return data
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList();
  }

  static Future<void> addFavorite({
    required String id,
    required String title,
    required String subtitle,
    required String type,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    if (favorites.any((item) => item['id'] == id)) {
      return;
    }

    favorites.add({
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'type': type,
    });

    await prefs.setStringList(
      _storageKey,
      favorites.map((item) => jsonEncode(item)).toList(),
    );
  }

  static Future<void> removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.removeWhere((item) => item['id'] == id);

    await prefs.setStringList(
      _storageKey,
      favorites.map((item) => jsonEncode(item)).toList(),
    );
  }

  static Future<bool> isFavorite(String id) async {
    final favorites = await getFavorites();

    return favorites.any((item) => item['id'] == id);
  }
}
