import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// Builds the single light theme used by every flavor.
ThemeData buildNexusTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: NexusColors.primary,
        brightness: Brightness.light,
      ).copyWith(
        primary: NexusColors.primary,
        onPrimary: NexusColors.primaryContrast,
        surface: NexusColors.bgMain,
        onSurface: NexusColors.textPrimary,
        error: NexusColors.danger,
      );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: NexusColors.bgMain,
    fontFamily: NexusTypography.fontFamily,
    fontFamilyFallback: NexusTypography.fontFamilyFallback,
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: NexusColors.bgMain,
      foregroundColor: NexusColors.textPrimary,
      elevation: 0,
      centerTitle: false,
    ),
    dividerTheme: const DividerThemeData(color: NexusColors.borderColor),
    cardTheme: base.cardTheme.copyWith(
      color: NexusColors.bgElevated,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: NexusColors.borderColor),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: NexusColors.primary,
        foregroundColor: NexusColors.primaryContrast,
        minimumSize: const Size.fromHeight(48),
      ),
    ),
  );
}
