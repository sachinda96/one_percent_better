import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Type scale from the design system. Inter for every role.
///
/// Mapping to Material's [TextTheme]:
///   display-lg        → displayLarge
///   display-lg-mobile → displayMedium
///   headline-lg       → headlineLarge
///   headline-md       → headlineMedium
///   title-lg          → titleLarge
///   title-md          → titleMedium
///   body-lg           → bodyLarge
///   body-md           → bodyMedium
///   label-lg          → labelLarge
///   label-md          → labelMedium
///   label-sm          → labelSmall
abstract final class AppTypography {
  static TextStyle _inter({
    required double size,
    required FontWeight weight,
    required double lineHeight,
    required double letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      height: lineHeight / size,
      letterSpacing: letterSpacing,
    );
  }

  static final displayLg = _inter(
      size: 40, weight: FontWeight.w700, lineHeight: 46, letterSpacing: -0.75);
  static final displayLgMobile = _inter(
      size: 30, weight: FontWeight.w700, lineHeight: 36, letterSpacing: -0.5);
  static final headlineLg = _inter(
      size: 28, weight: FontWeight.w700, lineHeight: 34, letterSpacing: -0.4);
  static final headlineMd = _inter(
      size: 22, weight: FontWeight.w600, lineHeight: 28, letterSpacing: -0.25);
  static final titleLg = _inter(
      size: 18, weight: FontWeight.w600, lineHeight: 24, letterSpacing: -0.15);
  static final titleMd = _inter(
      size: 16, weight: FontWeight.w600, lineHeight: 22, letterSpacing: 0);
  static final bodyLg = _inter(
      size: 16, weight: FontWeight.w400, lineHeight: 24, letterSpacing: 0);
  static final bodyMd = _inter(
      size: 14, weight: FontWeight.w400, lineHeight: 20, letterSpacing: 0);
  static final labelLg = _inter(
      size: 15, weight: FontWeight.w600, lineHeight: 20, letterSpacing: 0);
  static final labelMd = _inter(
      size: 13, weight: FontWeight.w500, lineHeight: 18, letterSpacing: 0.1);
  static final labelSm = _inter(
      size: 11, weight: FontWeight.w600, lineHeight: 14, letterSpacing: 0.2);

  static TextTheme textTheme(Color onSurface) {
    return TextTheme(
      displayLarge: displayLg,
      displayMedium: displayLgMobile,
      headlineLarge: headlineLg,
      headlineMedium: headlineMd,
      titleLarge: titleLg,
      titleMedium: titleMd,
      bodyLarge: bodyLg,
      bodyMedium: bodyMd,
      labelLarge: labelLg,
      labelMedium: labelMd,
      labelSmall: labelSm,
    ).apply(bodyColor: onSurface, displayColor: onSurface);
  }
}

extension TabularNums on TextStyle {
  /// Design rule: use tabular numerals for percentages, streaks, day counts.
  TextStyle get tabular =>
      copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
