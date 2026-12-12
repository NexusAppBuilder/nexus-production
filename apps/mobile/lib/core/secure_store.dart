import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'token_store.dart';

/// Android Keystore-backed token storage. Tokens never touch plain
/// SharedPreferences or the filesystem in cleartext (guide 06 §6).
class SecureTokenStore implements TokenStore {
  SecureTokenStore({FlutterSecureStorage? storage})
    // v11 defaults to Android Keystore AES-GCM with RSA key wrapping.
    : _storage = storage ?? const FlutterSecureStorage();

  static const _accessKey = 'nexus.access_token';
  static const _refreshKey = 'nexus.refresh_token';
  static const _expiresKey = 'nexus.expires_at';

  final FlutterSecureStorage _storage;

  @override
  Future<TokenPair?> read() async {
    final access = await _storage.read(key: _accessKey);
    final refresh = await _storage.read(key: _refreshKey);
    final expires = await _storage.read(key: _expiresKey);
    if (access == null || refresh == null || expires == null) {
      return null;
    }
    final expiresAt = DateTime.tryParse(expires);
    if (expiresAt == null) {
      await clear();
      return null;
    }
    return TokenPair(
      accessToken: access,
      refreshToken: refresh,
      expiresAt: expiresAt,
    );
  }

  @override
  Future<void> write(TokenPair pair) async {
    await _storage.write(key: _accessKey, value: pair.accessToken);
    await _storage.write(key: _refreshKey, value: pair.refreshToken);
    await _storage.write(
      key: _expiresKey,
      value: pair.expiresAt.toUtc().toIso8601String(),
    );
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _expiresKey);
  }
}
