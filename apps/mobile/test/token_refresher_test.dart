import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/token_refresher.dart';
import 'package:nexus_mobile/core/token_store.dart';

TokenPair expiredPair() => TokenPair(
  accessToken: 'old-access',
  refreshToken: 'refresh-1',
  expiresAt: DateTime.now().subtract(const Duration(minutes: 1)),
);

void main() {
  test('fresh tokens pass through without refreshing', () async {
    final store = InMemoryTokenStore();
    var calls = 0;
    final refresher = TokenRefresher(
      store: store,
      refresh: (token) async {
        calls++;
        throw StateError('must not refresh');
      },
    );

    final fresh = TokenPair(
      accessToken: 'a',
      refreshToken: 'r',
      expiresAt: DateTime.now().add(const Duration(hours: 1)),
    );
    expect(await refresher.ensureFresh(fresh), same(fresh));
    expect(calls, 0);
  });

  test('concurrent expiry shares one refresh (single-flight)', () async {
    final store = InMemoryTokenStore(expiredPair());
    var calls = 0;
    final refreshed = TokenPair(
      accessToken: 'new-access',
      refreshToken: 'refresh-2',
      expiresAt: DateTime.now().add(const Duration(minutes: 15)),
    );
    final refresher = TokenRefresher(
      store: store,
      refresh: (token) async {
        calls++;
        expect(token, 'refresh-1');
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return refreshed;
      },
    );

    final results = await Future.wait([
      refresher.ensureFresh(expiredPair()),
      refresher.ensureFresh(expiredPair()),
      refresher.ensureFresh(expiredPair()),
    ]);

    expect(calls, 1, reason: 'refresh must run exactly once');
    for (final pair in results) {
      expect(pair.accessToken, 'new-access');
    }
    expect((await store.read())?.accessToken, 'new-access');
  });

  test('a later expiry starts a new refresh', () async {
    final store = InMemoryTokenStore(expiredPair());
    var calls = 0;
    final refresher = TokenRefresher(
      store: store,
      refresh: (token) async {
        calls++;
        return TokenPair(
          accessToken: 'access-$calls',
          refreshToken: 'refresh-$calls',
          expiresAt: DateTime.now().add(const Duration(minutes: 15)),
        );
      },
    );

    await refresher.ensureFresh(expiredPair());
    await refresher.ensureFresh(expiredPair());
    expect(calls, 2);
  });
}
