import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Raised when the device browser/app storage cannot accept the state payload.
class StorageSaveException implements Exception {
  const StorageSaveException(this.message);

  final String message;

  @override
  String toString() => 'StorageSaveException: $message';
}

/// Versioned JSON storage backed by shared_preferences on Android and Web.
class LocalStorageService {
  LocalStorageService(this._prefs);

  static const String stateKey = 'playgroundlens_state_v1';

  final SharedPreferences _prefs;

  static Future<LocalStorageService> create() async =>
      LocalStorageService(await SharedPreferences.getInstance());

  Map<String, dynamic>? readState() {
    final raw = _prefs.getString(stateKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<void> writeState(Map<String, dynamic> payload) async {
    final encoded = jsonEncode(payload);
    try {
      final ok = await _prefs.setString(stateKey, encoded);
      if (!ok) {
        throw const StorageSaveException('Unable to write local storage.');
      }
    } on StorageSaveException {
      rethrow;
    } catch (error) {
      throw StorageSaveException(
        'Device storage is full or unavailable ($error). '
        'Try removing large damage photos.',
      );
    }
  }

  Future<void> clear() => _prefs.remove(stateKey);
}
