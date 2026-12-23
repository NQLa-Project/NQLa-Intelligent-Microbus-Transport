import 'package:material_ui/material_ui.dart';

/// NQLa (نقلة) primitive and semantic color tokens from DESIGN.md.
abstract final class NqColors {
  // Brand blues
  static const Color primary = Color(0xFF3C7ED3);
  static const Color primaryStrong = Color(0xFF2D66B5);
  static const Color primaryPressed = Color(0xFF245192);
  static const Color primaryDeep = Color(0xFF1C3E70);
  static const Color primaryLight = Color(0xFF83ABE2);
  static const Color primarySoft = Color(0xFFDCE8F8);

  // Warm amber accent
  static const Color accent = Color(0xFFF29A0E);
  static const Color accentHover = Color(0xFFD17E06);
  static const Color accentSoft = Color(0xFFFFF7E8);
  static const Color accentDark = Color(0xFFF8AC2A);

  // Light surfaces, borders & text
  static const Color canvas = Color(0xFFF2F0EF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceRaised = Color(0xFFF8F7F6);
  static const Color subtle = Color(0xFFEEF4FC);
  static const Color textPrimary = Color(0xFF0F2747);
  static const Color textSecondary = Color(0xFF5A6886);
  static const Color textTertiary = Color(0xFF8A95AB);
  static const Color borderDefault = Color(0xFFE6E3E1);
  static const Color borderStrong = Color(0xFFD3CFCC);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onAccent = Color(0xFF0F2747);

  // Dark surfaces, borders & text
  static const Color darkCanvas = Color(0xFF081222);
  static const Color darkSurface = Color(0xFF0E1A30);
  static const Color darkSurfaceRaised = Color(0xFF14233E);
  static const Color darkBrand = Color(0xFF5F93DA);
  static const Color darkBrandSoft = Color(0xFF1C2E4F);
  static const Color darkBorderDefault = Color(0xFF1C2E4F);
  static const Color darkBorderStrong = Color(0xFF2A4068);
  static const Color darkTextPrimary = Color(0xFFF2F0EF);
  static const Color darkTextSecondary = Color(0xFFB5BDCC);

  // Semantic error & success
  static const Color error = Color(0xFFE5484D);
  static const Color errorSoft = Color(0xFFFDE7E7);
  static const Color errorDark = Color(0xFFEE6B6F);
  static const Color errorDarkSoft = Color(0xFF43161A);
  static const Color success = Color(0xFF1FA463);

  /// Native splash background color matching `flutter_native_splash` in pubspec.yaml.
  static Color splashBackground(Brightness brightness) =>
      brightness == Brightness.dark ? primaryDeep : primary;

  /// Ambient coastal glow orb color behind the splash mark.
  static Color splashGlow(Brightness brightness) =>
      brightness == Brightness.dark ? darkBrand : primaryLight;

  /// Destination dot color on the splash mark.
  static Color splashAccent(Brightness brightness) =>
      brightness == Brightness.dark ? accentDark : accent;
}

/// Auto-themed Light/Dark semantic palette matching Figma's NQLa variables.
@immutable
class NqThemeColors extends ThemeExtension<NqThemeColors> {
  const NqThemeColors({
    required this.canvas,
    required this.surface,
    required this.surfaceRaised,
    required this.subtle,
    required this.brandStrong,
    required this.brandPressed,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.onBrand,
    required this.borderDefault,
    required this.borderStrong,
    required this.error,
    required this.errorSoft,
    required this.iconPrimary,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceRaised;
  final Color subtle;
  final Color brandStrong;
  final Color brandPressed;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color onBrand;
  final Color borderDefault;
  final Color borderStrong;
  final Color error;
  final Color errorSoft;
  final Color iconPrimary;

  static const NqThemeColors light = NqThemeColors(
    canvas: NqColors.canvas,
    surface: NqColors.surface,
    surfaceRaised: NqColors.surfaceRaised,
    subtle: NqColors.subtle,
    brandStrong: NqColors.primaryStrong,
    brandPressed: NqColors.primaryPressed,
    textPrimary: NqColors.textPrimary,
    textSecondary: NqColors.textSecondary,
    textTertiary: NqColors.textTertiary,
    onBrand: NqColors.onPrimary,
    borderDefault: NqColors.borderDefault,
    borderStrong: NqColors.borderStrong,
    error: NqColors.error,
    errorSoft: NqColors.errorSoft,
    iconPrimary: NqColors.textPrimary,
  );

  static const NqThemeColors dark = NqThemeColors(
    canvas: NqColors.darkCanvas,
    surface: NqColors.darkSurface,
    surfaceRaised: NqColors.darkSurfaceRaised,
    subtle: NqColors.darkSurfaceRaised,
    brandStrong: NqColors.primary,
    brandPressed: NqColors.primaryStrong,
    textPrimary: NqColors.darkTextPrimary,
    textSecondary: NqColors.darkTextSecondary,
    textTertiary: NqColors.textTertiary,
    onBrand: NqColors.onPrimary,
    borderDefault: NqColors.darkBorderDefault,
    borderStrong: NqColors.darkBorderStrong,
    error: NqColors.errorDark,
    errorSoft: NqColors.errorDarkSoft,
    iconPrimary: NqColors.darkTextPrimary,
  );

  static NqThemeColors of(BuildContext context) {
    final ext = Theme.of(context).extension<NqThemeColors>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  NqThemeColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceRaised,
    Color? subtle,
    Color? brandStrong,
    Color? brandPressed,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? onBrand,
    Color? borderDefault,
    Color? borderStrong,
    Color? error,
    Color? errorSoft,
    Color? iconPrimary,
  }) {
    return NqThemeColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      subtle: subtle ?? this.subtle,
      brandStrong: brandStrong ?? this.brandStrong,
      brandPressed: brandPressed ?? this.brandPressed,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      onBrand: onBrand ?? this.onBrand,
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      iconPrimary: iconPrimary ?? this.iconPrimary,
    );
  }

  @override
  NqThemeColors lerp(ThemeExtension<NqThemeColors>? other, double t) {
    if (other is! NqThemeColors) return this;
    return NqThemeColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      subtle: Color.lerp(subtle, other.subtle, t)!,
      brandStrong: Color.lerp(brandStrong, other.brandStrong, t)!,
      brandPressed: Color.lerp(brandPressed, other.brandPressed, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
    );
  }
}
