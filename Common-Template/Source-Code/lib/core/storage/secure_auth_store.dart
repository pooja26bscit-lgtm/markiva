import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../models/user_profile.dart';

abstract class AuthStorage {
  Future<Map<String, UserAccount>> readAccounts();
  Future<void> writeAccounts(Map<String, UserAccount> accounts);
  Future<String?> readSessionId();
  Future<void> writeSessionId(String? userId);
  Future<void> clear();
}

class SecureAuthStore implements AuthStorage {
  static const String _accountsKey = 'markiva_auth_accounts_v1';
  static const String _sessionKey = 'markiva_auth_session_v1';

  SecureAuthStore({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  @override
  Future<Map<String, UserAccount>> readAccounts() async {
    final raw = await _storage.read(key: _accountsKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};
      return decoded.map(
        (key, value) => MapEntry(
          key.toLowerCase(),
          UserAccount.fromJson(value as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> writeAccounts(Map<String, UserAccount> accounts) async {
    final encoded = jsonEncode(
      accounts.map((key, value) => MapEntry(key.toLowerCase(), value.toJson())),
    );
    await _storage.write(key: _accountsKey, value: encoded);
  }

  @override
  Future<String?> readSessionId() => _storage.read(key: _sessionKey);

  @override
  Future<void> writeSessionId(String? userId) async {
    if (userId == null || userId.isEmpty) {
      await _storage.delete(key: _sessionKey);
    } else {
      await _storage.write(key: _sessionKey, value: userId);
    }
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _accountsKey);
    await _storage.delete(key: _sessionKey);
  }
}
