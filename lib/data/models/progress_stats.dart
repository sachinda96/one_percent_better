import 'package:flutter/foundation.dart';

/// Aggregated stats for the Progress tab and streak badges.
@immutable
class ProgressStats {
  const ProgressStats({
    required this.currentStreakDays,
    required this.bestStreakDays,
    required this.totalTasksCompleted,
    required this.totalMinutesInvested,
    required this.improvementPercent,
    required this.weeklyCompletions,
    required this.monthlyCompletions,
  });

  final int currentStreakDays;
  final int bestStreakDays;
  final int totalTasksCompleted;
  final int totalMinutesInvested;

  /// "You're 12% better than when you started".
  final int improvementPercent;

  /// Completed tasks per day this week, Monday first (length 7).
  final List<int> weeklyCompletions;

  /// Completed tasks per week this month, week 1 first.
  final List<int> monthlyCompletions;

  double get hoursInvested => totalMinutesInvested / 60;
  int get completedThisWeek => weeklyCompletions.fold(0, (a, b) => a + b);
  int get completedThisMonth => monthlyCompletions.fold(0, (a, b) => a + b);
}

/// Stats for one goal (Goal detail → Stats tab).
@immutable
class GoalStats {
  const GoalStats({
    required this.completionRate,
    required this.streakDays,
    required this.tasksDone,
    required this.minutesSpent,
  });

  /// 0.0–1.0 share of due tasks that were completed.
  final double completionRate;
  final int streakDays;
  final int tasksDone;
  final int minutesSpent;

  double get hoursSpent => minutesSpent / 60;
}
