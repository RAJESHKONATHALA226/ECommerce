import 'package:shared_preferences/shared_preferences.dart';

/// Key-value persistence, abstracted so tests can run without a device.
abstract class StorageService {
  String? read(String key);
  Future<void> write(String key, String value);
}

class PrefsStorageService implements StorageService {
  PrefsStorageService._(this._prefs);

  final SharedPreferences _prefs;

  static Future<PrefsStorageService> create() async =>
      PrefsStorageService._(await SharedPreferences.getInstance());

  @override
  String? read(String key) => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) async {
    await _prefs.setString(key, value);
  }
}

class MemoryStorageService implements StorageService {
  final Map<String, String> _data = {};

  @override
  String? read(String key) => _data[key];

  @override
  Future<void> write(String key, String value) async {
    _data[key] = value;
  }
}
