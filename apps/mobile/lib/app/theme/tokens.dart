import 'package:material_ui/material_ui.dart';

/// Design tokens copied from the approved prototype
/// (`nexus-social-shell-v16.html`). The prototype is the floor, not the
/// ceiling: components may extend these values, never replace the palette.
abstract final class NexusColors {
  static const primary = Color(0xFFFD013E);
  static const primaryStrong = Color(0xFFD40033);
  static const primaryContrast = Color(0xFFFFFFFF);

  static const bgMain = Color(0xFFFFFFFF);
  static const bgSurface = Color(0xFFF6F6F4);
  static const bgElevated = Color(0xFFFFFFFF);
  static const bgInset = Color(0xFFF1F1EF);

  static const textPrimary = Color(0xFF0F0F0F);
  static const textSecondary = Color(0xFF70706F);
  static const textTertiary = Color(0xFF9C9C9A);
  static const textInverse = Color(0xFFFFFFFF);

  static const borderColor = Color(0xFFE8E7E3);
  static const borderStrong = Color(0xFFD2D1CC);

  static const success = Color(0xFF1FA971);
  static const danger = Color(0xFFE60023);
  static const warning = Color(0xFFB7791F);
}

/// Myanmar-first typography: Noto Sans Myanmar with Latin fallbacks.
abstract final class NexusTypography {
  static const fontFamily = 'Noto Sans Myanmar';
  static const fontFamilyFallback = <String>['Myanmar Text', 'Inter'];
}
