import 'package:flutter/foundation.dart';

import 'date_utils.dart';
import 'enums.dart';

@immutable
class Goal {
  const Goal({
    required this.id,
    required this.title,
    required this.category,
    required this.startDate,
    required this.durationDays,
    required this.scheduleDays,
    required this.minutesPerDay,
    required this.dayPart,
    this.status = GoalStatus.active,
    this.taskSource,
    this.plannedTaskCount = 0,
    this.completedTaskCount = 0,
  });

  final String id;
  final String title;
  final GoalCategory category;
  final DateTime startDate;

  /// Total length of the goal, e.g. 90 days.
  final int durationDays;

  /// Days of the week the user works on this goal.
  final Set<Weekday> scheduleDays;
  final int minutesPerDay;
  final DayPart dayPart;
  final GoalStatus status;

  /// Null until the user has chosen how to create tasks.
  final TaskSource? taskSource;

  final int plannedTaskCount;
  final int completedTaskCount;

  int get daysPerWeek => scheduleDays.length;
  bool get isDaily => scheduleDays.length == 7;
  bool get hasTasks => plannedTaskCount > 0;

  /// 1-based day number relative to [now], clamped to the goal's duration.
  int dayNumber(DateTime now) {
    final start = dateOnly(startDate);
    final today = dateOnly(now);
    final elapsed = today.difference(start).inDays + 1;
    return elapsed.clamp(1, durationDays);
  }

  /// 0.0–1.0 based on completed vs planned tasks.
  double get progress =>
      plannedTaskCount == 0 ? 0 : completedTaskCount / plannedTaskCount;

  Goal copyWith({
    String? title,
    GoalCategory? category,
    DateTime? startDate,
    int? durationDays,
    Set<Weekday>? scheduleDays,
    int? minutesPerDay,
    DayPart? dayPart,
    GoalStatus? status,
    TaskSource? taskSource,
    int? plannedTaskCount,
    int? completedTaskCount,
  }) {
    return Goal(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      startDate: startDate ?? this.startDate,
      durationDays: durationDays ?? this.durationDays,
      scheduleDays: scheduleDays ?? this.scheduleDays,
      minutesPerDay: minutesPerDay ?? this.minutesPerDay,
      dayPart: dayPart ?? this.dayPart,
      status: status ?? this.status,
      taskSource: taskSource ?? this.taskSource,
      plannedTaskCount: plannedTaskCount ?? this.plannedTaskCount,
      completedTaskCount: completedTaskCount ?? this.completedTaskCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is Goal &&
      other.id == id &&
      other.title == title &&
      other.category == category &&
      other.startDate == startDate &&
      other.durationDays == durationDays &&
      setEquals(other.scheduleDays, scheduleDays) &&
      other.minutesPerDay == minutesPerDay &&
      other.dayPart == dayPart &&
      other.status == status &&
      other.taskSource == taskSource &&
      other.plannedTaskCount == plannedTaskCount &&
      other.completedTaskCount == completedTaskCount;

  @override
  int get hashCode => Object.hash(
        id,
        title,
        category,
        startDate,
        durationDays,
        Object.hashAllUnordered(scheduleDays),
        minutesPerDay,
        dayPart,
        status,
        taskSource,
        plannedTaskCount,
        completedTaskCount,
      );
}
