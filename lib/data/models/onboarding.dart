import 'package:flutter/foundation.dart';

/// One selectable answer. [iconKey] is a Material Symbols name
/// (e.g. "smartphone", "bedtime") that the UI maps to an icon.
@immutable
class OnboardingOption {
  const OnboardingOption({
    required this.id,
    required this.label,
    this.iconKey,
  });

  final String id;
  final String label;
  final String? iconKey;
}

/// One of the onboarding questions. All questions render with the same
/// reusable screen (design/onboarding_step_3).
@immutable
class OnboardingQuestion {
  const OnboardingQuestion({
    required this.id,
    required this.title,
    required this.options,
    this.subtitle,
    this.multiSelect = false,
    this.skippable = true,
    this.summaryLabel,
    this.summaryIconKey,
  });

  final String id;
  final String title;
  final String? subtitle;
  final List<OnboardingOption> options;
  final bool multiSelect;
  final bool skippable;

  /// Label used on the profile summary (design/onboarding_complete),
  /// e.g. "Best time". Null means the answer isn't shown there.
  final String? summaryLabel;
  final String? summaryIconKey;
}

/// The user's onboarding answers: question id → selected option ids.
@immutable
class UserProfile {
  const UserProfile({
    required this.name,
    this.answers = const {},
    this.onboardingComplete = false,
  });

  final String name;
  final Map<String, List<String>> answers;
  final bool onboardingComplete;

  List<String> answerFor(String questionId) => answers[questionId] ?? const [];

  UserProfile copyWith({
    String? name,
    Map<String, List<String>>? answers,
    bool? onboardingComplete,
  }) {
    return UserProfile(
      name: name ?? this.name,
      answers: answers ?? this.answers,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is UserProfile &&
      other.name == name &&
      other.onboardingComplete == onboardingComplete &&
      mapEquals(other.answers, answers);

  @override
  int get hashCode => Object.hash(name, onboardingComplete, answers.length);
}
