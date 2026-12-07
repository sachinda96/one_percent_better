import 'package:material_ui/material_ui.dart';

/// Spacing scale (4/8px rhythm).
abstract final class AppSpacing {
  static const double xs = 4; // gutter-xs
  static const double sm = 8; // gutter-sm
  static const double md = 16; // gutter-md
  static const double lg = 24; // gutter-lg
  static const double xl = 32; // gutter-xl
  static const double section = 48;

  /// Onboarding & welcome screens.
  static const double pageMargin = 24;

  /// Dense main tab views (16–20px in the spec).
  static const double tabPageMargin = 20;

  /// Minimum tap target height for text links.
  static const double minTapTarget = 44;
}

/// Corner radii.
abstract final class AppRadius {
  static const double sm = 4;
  static const double base = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double full = 9999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius baseAll = BorderRadius.all(Radius.circular(base));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius fullAll = BorderRadius.all(Radius.circular(full));
}

/// Soft ambient shadows used instead of heavy borders.
abstract final class AppShadows {
  /// Cards: 0 4px 20px -2px rgba(11, 28, 48, 0.06)
  static const card = [
    BoxShadow(
      offset: Offset(0, 4),
      blurRadius: 20,
      spreadRadius: -2,
      color: Color(0x0F0B1C30),
    ),
  ];

  /// Primary button: 0 8px 20px -4px rgba(79, 70, 229, 0.35)
  static const primaryButton = [
    BoxShadow(
      offset: Offset(0, 8),
      blurRadius: 20,
      spreadRadius: -4,
      color: Color(0x594F46E5),
    ),
  ];

  /// Selected option tile: 0 4px 16px -2px rgba(79, 70, 229, 0.12)
  static const selected = [
    BoxShadow(
      offset: Offset(0, 4),
      blurRadius: 16,
      spreadRadius: -2,
      color: Color(0x1F4F46E5),
    ),
  ];

  /// Bottom nav: 0 -4px 20px -2px rgba(11, 28, 48, 0.05)
  static const bottomNav = [
    BoxShadow(
      offset: Offset(0, -4),
      blurRadius: 20,
      spreadRadius: -2,
      color: Color(0x0D0B1C30),
    ),
  ];
}

/// Motion tokens.
abstract final class AppMotion {
  static const stateChange = Duration(milliseconds: 100);
  static const stateChangeCurve = Curves.easeOut;

  static const surfaceEnter = Duration(milliseconds: 220);
  static const surfaceEnterCurve = Cubic(0.2, 0, 0, 1);

  static const surfaceExit = Duration(milliseconds: 150);
  static const surfaceExitCurve = Cubic(0.3, 0, 1, 1);

  /// Respect the platform's reduce-motion setting.
  static Duration of(BuildContext context, Duration d) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : d;
}
