import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every key in the source ARB must exist in every translation (guide 06 §8).
/// Missing keys are caught here rather than as a runtime lookup failure.
void main() {
  test('Myanmar and English ARB files share the same keys', () {
    final my = _keys(File('lib/l10n/app_my.arb'));
    final en = _keys(File('lib/l10n/app_en.arb'));

    expect(en.difference(my), isEmpty, reason: 'keys only in app_en.arb');
    expect(my.difference(en), isEmpty, reason: 'keys only in app_my.arb');
    expect(my, isNotEmpty);
  });
}

Set<String> _keys(File file) {
  final decoded = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return decoded.keys.where((k) => !k.startsWith('@')).toSet();
}
