import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/env.dart';
import '../features/providers.dart';
import 'app.dart';

/// Single entry used by every flavor. Configuration errors (for example a prod
/// build without API_BASE) throw before `runApp`, so the app never starts in a
/// half-configured state.
Future<void> bootstrap(AppEnv env) async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      overrides: [appEnvironmentProvider.overrideWithValue(env)],
      child: const NexusApp(),
    ),
  );
}
