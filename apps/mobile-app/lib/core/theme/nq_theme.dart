import 'package:material_ui/material_ui.dart';

import 'nq_colors.dart';

/// Builds Light and Dark [ThemeData] configured with the Alexandria font family
/// and [NqThemeColors] semantic extension.
abstract final class NqTheme {
  static const String fontFamily = 'Alexandria';

  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: NqColors.surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: NqColors.primary,
        primary: NqColors.primaryStrong,
        secondary: NqColors.accent,
        surface: NqColors.surface,
        error: NqColors.error,
      ),
      extensions: const <ThemeExtension<dynamic>>[NqThemeColors.light],
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: NqColors.darkSurface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: NqColors.primary,
        brightness: Brightness.dark,
        primary: NqColors.primary,
        secondary: NqColors.accentDark,
        surface: NqColors.darkSurface,
        error: NqColors.errorDark,
      ),
      extensions: const <ThemeExtension<dynamic>>[NqThemeColors.dark],
    );
  }
}
