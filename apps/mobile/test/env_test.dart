import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/env.dart';

void main() {
  group('resolveApiBase', () {
    test('keeps an explicit value for every flavor', () {
      for (final flavor in AppFlavor.values) {
        expect(
          AppEnv.resolveApiBase(flavor, 'https://api.example.mm'),
          'https://api.example.mm',
        );
      }
    });

    test('dev and staging fall back to the emulator loopback', () {
      expect(AppEnv.resolveApiBase(AppFlavor.dev, ''), 'http://10.0.2.2:8080');
      expect(AppEnv.resolveApiBase(AppFlavor.stg, ''), 'http://10.0.2.2:8080');
    });

    test('prod without an explicit base throws at startup', () {
      expect(() => AppEnv.resolveApiBase(AppFlavor.prod, ''), throwsStateError);
    });
  });

  group('resolveWsBase', () {
    test('derives ws from http and wss from https', () {
      expect(
        AppEnv.resolveWsBase('http://10.0.2.2:8080', ''),
        'ws://10.0.2.2:8080',
      );
      expect(
        AppEnv.resolveWsBase('https://api.example.mm', ''),
        'wss://api.example.mm',
      );
    });

    test('honours an explicit value', () {
      expect(
        AppEnv.resolveWsBase('https://api.example.mm', 'wss://live.example.mm'),
        'wss://live.example.mm',
      );
    });
  });

  test('fromDefines wires everything together', () {
    final env = AppEnv.fromDefines(
      flavor: AppFlavor.dev,
      apiBase: 'http://192.168.1.10:8080',
    );
    expect(env.flavor, AppFlavor.dev);
    expect(env.flavorName, 'dev');
    expect(env.apiBase, 'http://192.168.1.10:8080');
    expect(env.wsBase, 'ws://192.168.1.10:8080');
  });
}
