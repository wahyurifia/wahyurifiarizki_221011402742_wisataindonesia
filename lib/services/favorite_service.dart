import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const _kunci = 'favorite_wisata';
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static List<String> getAll() {
    final raw = _prefs?.getString(_kunci);
    if (raw == null) return [];
    return List<String>.from(jsonDecode(raw));
  }

  static bool isFavorite(String nama) => getAll().contains(nama);

  static Future<void> toggle(String nama) async {
    final list = getAll();
    if (list.contains(nama)) {
      list.remove(nama);
    } else {
      list.add(nama);
    }
    await _prefs?.setString(_kunci, jsonEncode(list));
    // reload dari storage supaya state sinkron
    _prefs = await SharedPreferences.getInstance();
  }
}
