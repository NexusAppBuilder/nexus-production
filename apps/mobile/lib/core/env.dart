/// Build-time environment for the mobile app.
///
/// Values arrive through `--dart-define` (guide 06 §5): `API_BASE`,
/// `WS_BASE`, `GOOGLE_SERVER_CLIENT_ID`, `SENTRY_DSN`. Nothing secret is
/// compiled in; the server decides what the client may do (S-03).
library;

enum AppFlavor { dev, stg, prod }

class AppEnv {
  const AppEnv({
    required this.flavor,
    required this.apiBase,
    required this.wsBase,
    this.googleServerClientId = '',
    this.sentryDsn = '',
  });

  /// Builds the environment from compile-time defines. `flavor` comes from the
  /// entrypoint (main_dev/stg/prod.dart), not from FLAVOR, so a mis-set
  /// define cannot silently turn a production build into a dev one.
  factory AppEnv.fromDefines({
    required AppFlavor flavor,
    String apiBase = const String.fromEnvironment('API_BASE'),
    String wsBase = const String.fromEnvironment('WS_BASE'),
    String googleServerClientId = const String.fromEnvironment(
      'GOOGLE_SERVER_CLIENT_ID',
    ),
    String sentryDsn = const String.fromEnvironment('SENTRY_DSN'),
  }) {
    final resolvedApi = resolveApiBase(flavor, apiBase);
    return AppEnv(
      flavor: flavor,
      apiBase: resolvedApi,
      wsBase: resolveWsBase(resolvedApi, wsBase),
      googleServerClientId: googleServerClientId,
      sentryDsn: sentryDsn,
    );
  }

  final AppFlavor flavor;
  final String apiBase;
  final String wsBase;
  final String googleServerClientId;
  final String sentryDsn;

  String get flavorName => flavor.name;

  /// dev/stg default to the Android emulator loopback (10.0.2.2) so a fresh
  /// checkout can talk to `docker compose` without extra flags. Production
  /// must be given an explicit API_BASE; there is no baked-in prod URL.
  static String resolveApiBase(AppFlavor flavor, String provided) {
    if (provided.isNotEmpty) {
      return provided;
    }
    if (flavor == AppFlavor.prod) {
      throw StateError(
        'API_BASE must be provided for the prod flavor '
        '(--dart-define=API_BASE=https://...).',
      );
    }
    return 'http://10.0.2.2:8080';
  }

  /// WS_BASE defaults to the API host with the ws/wss scheme.
  static String resolveWsBase(String apiBase, String provided) {
    if (provided.isNotEmpty) {
      return provided;
    }
    final uri = Uri.parse(apiBase);
    return uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws').toString();
  }
}
