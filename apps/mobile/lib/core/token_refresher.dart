import 'token_store.dart';

typedef RefreshFn = Future<TokenPair> Function(String refreshToken);

/// Refreshes an expired access token at most once for concurrent callers.
///
/// Single-flight matters because a burst of requests after a token expiry
/// would otherwise race the refresh endpoint and trigger server-side reuse
/// detection (guide 04 §refresh rotation).
class TokenRefresher {
  TokenRefresher({required this.store, required this.refresh});

  final TokenStore store;
  final RefreshFn refresh;
  Future<TokenPair>? _inFlight;

  Future<TokenPair> ensureFresh(TokenPair current) {
    if (!current.isExpired) {
      return Future.value(current);
    }
    final pending = _inFlight;
    if (pending != null) {
      return pending;
    }
    final future = _refreshOnce(current.refreshToken);
    _inFlight = future.whenComplete(() {
      _inFlight = null;
    });
    return _inFlight!;
  }

  Future<TokenPair> _refreshOnce(String refreshToken) async {
    final pair = await refresh(refreshToken);
    await store.write(pair);
    return pair;
  }
}
