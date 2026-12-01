
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

// Storage blueprint
abstract class StorageService {
  String? read(String key);

  void write(String key, String value);
}

// Save data on the device
class PrefsStorageService implements StorageService {
  final SharedPreferences prefs;

  PrefsStorageService(this.prefs);

  // Create storage
  static Future<PrefsStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();

    return PrefsStorageService(prefs);
  }

  // Read saved data
  @override
  String? read(String key) {
    return prefs.getString(key);
  }

  // Save data
  @override
  void write(String key, String value) {
    unawaited(prefs.setString(key, value));
  }
}

// Save data temporarily
class MemoryStorageService implements StorageService {
  final Map<String, String> data = {};

  // Read data
  @override
  String? read(String key) {
    return data[key];
  }

  // Save data
  @override
  void write(String key, String value) {
    data[key] = value;
  }
}
