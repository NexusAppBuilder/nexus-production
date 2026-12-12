import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/app/theme/tokens.dart';

void main() {
  test('primary brand colour matches the approved prototype', () {
    expect(NexusColors.primary.toARGB32(), 0xFFFD013E);
    expect(NexusColors.primaryStrong.toARGB32(), 0xFFD40033);
    expect(NexusColors.bgSurface.toARGB32(), 0xFFF6F6F4);
    expect(NexusColors.textPrimary.toARGB32(), 0xFF0F0F0F);
    expect(NexusColors.danger.toARGB32(), 0xFFE60023);
  });
}
