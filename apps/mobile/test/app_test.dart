import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/app/app.dart';
import 'package:nexus_mobile/core/env.dart';
import 'package:nexus_mobile/features/home/home_screen.dart';
import 'package:nexus_mobile/features/providers.dart';

void main() {
  testWidgets('app boots to the home screen with the active environment', (
    tester,
  ) async {
    final env = AppEnv.fromDefines(
      flavor: AppFlavor.stg,
      apiBase: 'https://stg.example.mm',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appEnvironmentProvider.overrideWithValue(env)],
        child: const NexusApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('stg'), findsOneWidget);
    expect(find.text('https://stg.example.mm'), findsOneWidget);
  });
}
