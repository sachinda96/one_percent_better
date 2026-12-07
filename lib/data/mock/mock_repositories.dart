import '../models/models.dart';
import '../repositories/repositories.dart';
import 'mock_data.dart';

/// Shared in-memory state for all mock repositories, so a change made
/// through one repository (e.g. completing a task) is visible to the others
/// (e.g. the goal's completed count).
class MockStore {
  MockStore({DateTime Function()? clock}) : clock = clock ?? DateTime.now {
    final seed = MockSeed(this.clock());
    goals = {for (final g in seed.goals()) g.id: g};
    tasks = {for (final t in seed.tasks()) t.id: t};
    profile = seed.profile();
    settings = seed.settings();
    progress = seed.progress();
  }

  final DateTime Function() clock;
  late Map<String, Goal> goals;
  late Map<String, GoalTask> tasks;
  late UserProfile profile;
  late AppSettings settings;
  late ProgressStats progress;

  int _nextId = 1000;
  String newId(String prefix) => '$prefix${_nextId++}';

  /// Small artificial delay so loading states are exercised.
  Future<void> latency([int ms = 150]) =>
      Future<void>.delayed(Duration(milliseconds: ms));
}

class MockGoalRepository implements GoalRepository {
  MockGoalRepository(this._store);
  final MockStore _store;

  @override
  Future<List<Goal>> getGoals() async {
    await _store.latency();
    return _store.goals.values.toList(growable: false);
  }

  @override
  Future<Goal?> getGoal(String id) async {
    await _store.latency();
    return _store.goals[id];
  }

  @override
  Future<Goal> createGoal({
    required String title,
    required GoalCategory category,
    required int durationDays,
    required Set<Weekday> scheduleDays,
    required int minutesPerDay,
    required DayPart dayPart,
  }) async {
    await _store.latency();
    final goal = Goal(
      id: _store.newId('g'),
      title: title,
      category: category,
      startDate: dateOnly(_store.clock()),
      durationDays: durationDays,
      scheduleDays: scheduleDays,
      minutesPerDay: minutesPerDay,
      dayPart: dayPart,
    );
    _store.goals[goal.id] = goal;
    return goal;
  }

  @override
  Future<Goal> updateGoal(Goal goal) async {
    await _store.latency();
    if (!_store.goals.containsKey(goal.id)) {
      throw StateError('Goal ${goal.id} not found');
    }
    _store.goals[goal.id] = goal;
    return goal;
  }

  @override
  Future<Goal> setStatus(String id, GoalStatus status) async {
    final goal = _store.goals[id];
    if (goal == null) throw StateError('Goal $id not found');
    return updateGoal(goal.copyWith(status: status));
  }

  @override
  Future<void> deleteGoal(String id) async {
    await _store.latency();
    _store.goals.remove(id);
    _store.tasks.removeWhere((_, t) => t.goalId == id);
  }
}

class MockTaskRepository implements TaskRepository {
  MockTaskRepository(this._store);
  final MockStore _store;

  @override
  Future<List<GoalTask>> getTasksForDate(DateTime date) async {
    await _store.latency();
    return _store.tasks.values
        .where((t) => isSameDay(t.scheduledDate, date))
        .toList(growable: false);
  }

  @override
  Future<List<GoalTask>> getTasksForGoal(String goalId) async {
    await _store.latency();
    return _store.tasks.values.where((t) => t.goalId == goalId).toList()
      ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));
  }

  @override
  Future<GoalTask> setTaskStatus(String taskId, TaskStatus status) async {
    await _store.latency(50);
    final task = _store.tasks[taskId];
    if (task == null) throw StateError('Task $taskId not found');

    final wasDone = task.isCompleted;
    final isDone = status == TaskStatus.completed;
    final updated = GoalTask(
      id: task.id,
      goalId: task.goalId,
      title: task.title,
      durationMinutes: task.durationMinutes,
      scheduledDate: task.scheduledDate,
      status: status,
      completedAt: isDone ? _store.clock() : null,
    );
    _store.tasks[taskId] = updated;

    if (wasDone != isDone) {
      final goal = _store.goals[task.goalId];
      if (goal != null) {
        _store.goals[goal.id] = goal.copyWith(
          completedTaskCount: goal.completedTaskCount + (isDone ? 1 : -1),
        );
      }
    }
    return updated;
  }

  @override
  Future<GoalTask> rescheduleTask(String taskId, DateTime newDate) async {
    await _store.latency();
    final task = _store.tasks[taskId];
    if (task == null) throw StateError('Task $taskId not found');
    // A missed task becomes pending again; completed tasks keep their state.
    final updated = task.copyWith(
      scheduledDate: dateOnly(newDate),
      status: task.isMissed ? TaskStatus.pending : task.status,
    );
    _store.tasks[taskId] = updated;
    return updated;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _store.latency();
    final task = _store.tasks.remove(taskId);
    if (task == null) return;
    final goal = _store.goals[task.goalId];
    if (goal != null) {
      _store.goals[goal.id] = goal.copyWith(
        plannedTaskCount: (goal.plannedTaskCount - 1).clamp(0, 1 << 30),
        completedTaskCount: goal.completedTaskCount - (task.isCompleted ? 1 : 0),
      );
    }
  }

  @override
  Future<List<TaskDraft>> generateAiPlan(String goalId) async {
    await _store.latency(900);
    final goal = _store.goals[goalId];
    if (goal == null) throw StateError('Goal $goalId not found');

    // Generic, goal-agnostic templates. A real implementation would call an
    // AI service with the user's profile and goal.
    final t = goal.title;
    final templates = <String>[
      'Map out the basics of $t',
      'Learn the 20 core concepts of $t',
      'Practice a focused drill for $t',
      'Review and repeat what you learned',
      'Try a small real-world challenge',
      'Reflect on progress and adjust',
    ];

    final days = goal.scheduleDays.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    final perWeek = days.length.clamp(1, 3);

    return [
      for (var i = 0; i < templates.length; i++)
        TaskDraft(
          title: templates[i],
          durationMinutes: goal.minutesPerDay,
          weekNumber: i ~/ perWeek + 1,
          weekday: days.isEmpty ? null : days[(i % perWeek) * days.length ~/ perWeek],
        ),
    ];
  }

  @override
  Future<List<GoalTask>> saveTasks(
    String goalId,
    List<TaskDraft> drafts, {
    required TaskSource source,
    bool autoSchedule = true,
  }) async {
    await _store.latency();
    final goal = _store.goals[goalId];
    if (goal == null) throw StateError('Goal $goalId not found');

    final today = dateOnly(_store.clock());
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final autoDates = _scheduleDates(goal, today).iterator;

    final saved = <GoalTask>[];
    for (final d in drafts) {
      DateTime date;
      if (d.weekday != null) {
        final week = (d.weekNumber ?? 1) - 1;
        date = weekStart.add(Duration(days: week * 7 + d.weekday!.index));
        if (date.isBefore(today)) date = date.add(const Duration(days: 7));
      } else if (autoSchedule && autoDates.moveNext()) {
        date = autoDates.current;
      } else {
        date = today;
      }
      final task = GoalTask(
        id: _store.newId('t'),
        goalId: goalId,
        title: d.title,
        durationMinutes: d.durationMinutes,
        scheduledDate: date,
      );
      _store.tasks[task.id] = task;
      saved.add(task);
    }

    _store.goals[goalId] = goal.copyWith(
      taskSource: source,
      plannedTaskCount: goal.plannedTaskCount + saved.length,
    );
    return saved;
  }

  /// Endless sequence of dates on the goal's selected weekdays from [from].
  Iterable<DateTime> _scheduleDates(Goal goal, DateTime from) sync* {
    if (goal.scheduleDays.isEmpty) {
      for (var i = 0;; i++) {
        yield from.add(Duration(days: i));
      }
    }
    for (var i = 0;; i++) {
      final d = from.add(Duration(days: i));
      if (goal.scheduleDays.contains(Weekday.values[d.weekday - 1])) yield d;
    }
  }
}

class MockProfileRepository implements ProfileRepository {
  MockProfileRepository(this._store);
  final MockStore _store;

  @override
  Future<List<OnboardingQuestion>> getOnboardingQuestions() async {
    await _store.latency();
    return MockSeed.onboardingQuestions;
  }

  @override
  Future<UserProfile> getProfile() async {
    await _store.latency();
    return _store.profile;
  }

  @override
  Future<UserProfile> saveAnswer(
      String questionId, List<String> optionIds) async {
    await _store.latency(50);
    _store.profile = _store.profile.copyWith(
      answers: {..._store.profile.answers, questionId: List.unmodifiable(optionIds)},
    );
    return _store.profile;
  }

  @override
  Future<UserProfile> completeOnboarding() async {
    await _store.latency();
    _store.profile = _store.profile.copyWith(onboardingComplete: true);
    return _store.profile;
  }

  @override
  Future<UserProfile> updateName(String name) async {
    await _store.latency();
    _store.profile = _store.profile.copyWith(name: name);
    return _store.profile;
  }
}

class MockSettingsRepository implements SettingsRepository {
  MockSettingsRepository(this._store);
  final MockStore _store;

  @override
  Future<AppSettings> getSettings() async {
    await _store.latency();
    return _store.settings;
  }

  @override
  Future<AppSettings> updateSettings(AppSettings settings) async {
    await _store.latency(50);
    _store.settings = settings;
    return settings;
  }
}

class MockProgressRepository implements ProgressRepository {
  MockProgressRepository(this._store);
  final MockStore _store;

  @override
  Future<ProgressStats> getProgressStats() async {
    await _store.latency();
    return _store.progress;
  }

  @override
  Future<GoalStats> getGoalStats(String goalId) async {
    await _store.latency();
    final goal = _store.goals[goalId];
    if (goal == null) throw StateError('Goal $goalId not found');

    final tasks = _store.tasks.values.where((t) => t.goalId == goalId).toList()
      ..sort((a, b) => b.scheduledDate.compareTo(a.scheduledDate));
    final done = tasks.where((t) => t.isCompleted).toList();
    final due = tasks.where((t) => t.isCompleted || t.isMissed).length;

    // Streak: consecutive completed tasks counting back from the latest one,
    // skipping today's still-pending tasks.
    var streak = 0;
    for (final t in tasks) {
      if (t.status == TaskStatus.pending) continue;
      if (!t.isCompleted) break;
      streak++;
    }

    return GoalStats(
      completionRate: due == 0 ? 0 : done.length / due,
      streakDays: streak,
      tasksDone: goal.completedTaskCount,
      minutesSpent: goal.completedTaskCount * goal.minutesPerDay,
    );
  }
}
