import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

// StorageService reads and writes saved app data.
// It can use real device storage or temporary memory storage.
class StorageService {
  StorageService(this.prefs);

  StorageService.memory() : prefs = null;

  final SharedPreferences? prefs;
  final Map<String, String> memoryData = {};

  // Create real device storage at startup.
  static Future<StorageService> create() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // Read a saved value.
  String? read(String key) {
    if (prefs != null) {
      return prefs!.getString(key);
    }
    return memoryData[key];
  }

  // Write a saved value.
  void write(String key, String value) {
    if (prefs != null) {
      unawaited(prefs!.setString(key, value));
    } else {
      memoryData[key] = value;
    }
  }
}
