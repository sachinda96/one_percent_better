import '../models/models.dart';

/// Repository contracts. Screens talk to these through providers only —
/// never to mock data directly — so a real backend can be dropped in later.

abstract interface class GoalRepository {
  Future<List<Goal>> getGoals();
  Future<Goal?> getGoal(String id);

  Future<Goal> createGoal({
    required String title,
    required GoalCategory category,
    required int durationDays,
    required Set<Weekday> scheduleDays,
    required int minutesPerDay,
    required DayPart dayPart,
  });

  Future<Goal> updateGoal(Goal goal);
  Future<Goal> setStatus(String id, GoalStatus status);
  Future<void> deleteGoal(String id);
}

abstract interface class TaskRepository {
  /// All tasks (any goal) scheduled for [date].
  Future<List<GoalTask>> getTasksForDate(DateTime date);
  Future<List<GoalTask>> getTasksForGoal(String goalId);

  Future<GoalTask> setTaskStatus(String taskId, TaskStatus status);
  Future<GoalTask> rescheduleTask(String taskId, DateTime newDate);
  Future<void> deleteTask(String taskId);

  /// Builds a suggested plan for [goalId] (not saved).
  Future<List<TaskDraft>> generateAiPlan(String goalId);

  /// Saves drafts as scheduled tasks. With [autoSchedule], drafts without a
  /// weekday are spread across the goal's selected days.
  Future<List<GoalTask>> saveTasks(
    String goalId,
    List<TaskDraft> drafts, {
    required TaskSource source,
    bool autoSchedule = true,
  });
}

abstract interface class ProfileRepository {
  Future<List<OnboardingQuestion>> getOnboardingQuestions();
  Future<UserProfile> getProfile();
  Future<UserProfile> saveAnswer(String questionId, List<String> optionIds);
  Future<UserProfile> completeOnboarding();
  Future<UserProfile> updateName(String name);
}

abstract interface class SettingsRepository {
  Future<AppSettings> getSettings();
  Future<AppSettings> updateSettings(AppSettings settings);
}

abstract interface class ProgressRepository {
  Future<ProgressStats> getProgressStats();
  Future<GoalStats> getGoalStats(String goalId);
}
