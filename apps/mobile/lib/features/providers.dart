import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../core/api_client.dart';
import '../core/env.dart';
import '../core/graphql_client.dart';
import '../core/secure_store.dart';
import '../core/token_refresher.dart';
import '../core/token_store.dart';
import '../core/ws_client.dart';

/// Overridden in `bootstrap` before the widget tree starts.
final appEnvironmentProvider = Provider<AppEnv>(
  (ref) =>
      throw UnimplementedError('appEnvironmentProvider must be overridden'),
);

final tokenStoreProvider = Provider<TokenStore>((ref) => SecureTokenStore());

final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  final env = ref.watch(appEnvironmentProvider);
  return ApiClient(
    baseUri: Uri.parse(env.apiBase),
    client: ref.watch(httpClientProvider),
    tokens: ref.watch(tokenStoreProvider),
  );
});

final graphqlClientProvider = Provider<GraphqlClient>((ref) {
  final env = ref.watch(appEnvironmentProvider);
  return GraphqlClient(
    apiBase: Uri.parse(env.apiBase),
    client: ref.watch(httpClientProvider),
    tokens: ref.watch(tokenStoreProvider),
  );
});

final wsClientProvider = Provider<WsClient>((ref) {
  final env = ref.watch(appEnvironmentProvider);
  return WsClient(baseUri: Uri.parse(env.wsBase));
});

/// Single-flight refresh; the concrete refresh call arrives with auth (Phase 2).
final tokenRefresherProvider = Provider<TokenRefresher>((ref) {
  return TokenRefresher(
    store: ref.watch(tokenStoreProvider),
    refresh: (refreshToken) async {
      throw UnimplementedError('token refresh endpoint lands in Phase 2');
    },
  );
});
