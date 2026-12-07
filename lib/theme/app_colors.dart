import 'package:material_ui/material_ui.dart';

/// Raw color tokens from design/1_better_design_system.md.
///
/// Prefer reading colors from the theme (`Theme.of(context).colorScheme` or
/// `context.appColors`) in widgets. These constants exist so the theme has a
/// single source of truth.
abstract final class AppColors {
  static const primary = Color(0xFF4F46E5);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFFE2DFFF);
  static const onPrimaryContainer = Color(0xFF1D00A5);

  static const softGreen = Color(0xFF22C55E);
  static const onSoftGreen = Color(0xFF002109);

  static const success = Color(0xFF006E2F);
  static const onSuccess = Color(0xFFFFFFFF);
  static const successContainer = Color(0xFFC5FFC9);
  static const onSuccessContainer = Color(0xFF003915);

  static const surface = Color(0xFFF8FAFC);
  static const onSurface = Color(0xFF0B1C30);
  static const surfaceContainer = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF1F5F9);
  static const onSurfaceVariant = Color(0xFF38485D);

  static const outline = Color(0xFF68788F);
  static const outlineVariant = Color(0xFFE3E0F4);

  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF410002);
}

/// Brand colors that have no slot in Material's [ColorScheme].
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.softGreen,
    required this.onSoftGreen,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
  });

  /// Progress bars, completion rings, streak momentum.
  final Color softGreen;
  final Color onSoftGreen;

  /// Use for small green text on white/light surfaces (WCAG AA).
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  static const light = AppColorsExtension(
    softGreen: AppColors.softGreen,
    onSoftGreen: AppColors.onSoftGreen,
    success: AppColors.success,
    onSuccess: AppColors.onSuccess,
    successContainer: AppColors.successContainer,
    onSuccessContainer: AppColors.onSuccessContainer,
  );

  @override
  AppColorsExtension copyWith({
    Color? softGreen,
    Color? onSoftGreen,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
  }) {
    return AppColorsExtension(
      softGreen: softGreen ?? this.softGreen,
      onSoftGreen: onSoftGreen ?? this.onSoftGreen,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
    );
  }

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other == null) return this;
    return AppColorsExtension(
      softGreen: Color.lerp(softGreen, other.softGreen, t)!,
      onSoftGreen: Color.lerp(onSoftGreen, other.onSoftGreen, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(successContainer, other.successContainer, t)!,
      onSuccessContainer:
          Color.lerp(onSuccessContainer, other.onSuccessContainer, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
