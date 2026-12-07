import 'package:flutter/foundation.dart';

import 'enums.dart';

@immutable
class AppSettings {
  const AppSettings({
    this.reminderStyle = ReminderStyle.gentleNudge,
    this.reminderHour = 19,
    this.reminderMinute = 30,
    this.theme = AppThemePreference.light,
    this.languageCode = 'en',
    this.missedTaskBehavior = MissedTaskBehavior.moveToNextDay,
    this.subscription = SubscriptionTier.free,
  });

  final ReminderStyle reminderStyle;

  /// 24h reminder time.
  final int reminderHour;
  final int reminderMinute;
  final AppThemePreference theme;
  final String languageCode;
  final MissedTaskBehavior missedTaskBehavior;
  final SubscriptionTier subscription;

  AppSettings copyWith({
    ReminderStyle? reminderStyle,
    int? reminderHour,
    int? reminderMinute,
    AppThemePreference? theme,
    String? languageCode,
    MissedTaskBehavior? missedTaskBehavior,
    SubscriptionTier? subscription,
  }) {
    return AppSettings(
      reminderStyle: reminderStyle ?? this.reminderStyle,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      theme: theme ?? this.theme,
      languageCode: languageCode ?? this.languageCode,
      missedTaskBehavior: missedTaskBehavior ?? this.missedTaskBehavior,
      subscription: subscription ?? this.subscription,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.reminderStyle == reminderStyle &&
      other.reminderHour == reminderHour &&
      other.reminderMinute == reminderMinute &&
      other.theme == theme &&
      other.languageCode == languageCode &&
      other.missedTaskBehavior == missedTaskBehavior &&
      other.subscription == subscription;

  @override
  int get hashCode => Object.hash(reminderStyle, reminderHour, reminderMinute,
      theme, languageCode, missedTaskBehavior, subscription);
}
