import 'package:flutter/foundation.dart';

import 'enums.dart';

/// A single scheduled step toward a goal.
@immutable
class GoalTask {
  const GoalTask({
    required this.id,
    required this.goalId,
    required this.title,
    required this.durationMinutes,
    required this.scheduledDate,
    this.status = TaskStatus.pending,
    this.completedAt,
  });

  final String id;
  final String goalId;
  final String title;
  final int durationMinutes;

  /// Date the task is scheduled for (time component ignored).
  final DateTime scheduledDate;
  final TaskStatus status;
  final DateTime? completedAt;

  bool get isCompleted => status == TaskStatus.completed;
  bool get isMissed => status == TaskStatus.missed;

  GoalTask copyWith({
    String? title,
    int? durationMinutes,
    DateTime? scheduledDate,
    TaskStatus? status,
    DateTime? completedAt,
  }) {
    return GoalTask(
      id: id,
      goalId: goalId,
      title: title ?? this.title,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GoalTask &&
      other.id == id &&
      other.goalId == goalId &&
      other.title == title &&
      other.durationMinutes == durationMinutes &&
      other.scheduledDate == scheduledDate &&
      other.status == status &&
      other.completedAt == completedAt;

  @override
  int get hashCode => Object.hash(id, goalId, title, durationMinutes,
      scheduledDate, status, completedAt);
}

/// An unsaved task in a plan being reviewed (AI) or written (manual).
/// Becomes a [GoalTask] once the plan is saved and scheduled.
@immutable
class TaskDraft {
  const TaskDraft({
    required this.title,
    required this.durationMinutes,
    this.weekNumber,
    this.weekday,
  });

  final String title;
  final int durationMinutes;

  /// 1-based plan week (AI plans group tasks by week).
  final int? weekNumber;

  /// Suggested day; null means "auto-schedule".
  final Weekday? weekday;

  TaskDraft copyWith({
    String? title,
    int? durationMinutes,
    int? weekNumber,
    Weekday? weekday,
  }) {
    return TaskDraft(
      title: title ?? this.title,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      weekNumber: weekNumber ?? this.weekNumber,
      weekday: weekday ?? this.weekday,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TaskDraft &&
      other.title == title &&
      other.durationMinutes == durationMinutes &&
      other.weekNumber == weekNumber &&
      other.weekday == weekday;

  @override
  int get hashCode => Object.hash(title, durationMinutes, weekNumber, weekday);
}
