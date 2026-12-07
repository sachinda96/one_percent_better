import 'package:flutter_test/flutter_test.dart';
import 'package:one_percent_better/data/mock/mock_repositories.dart';
import 'package:one_percent_better/data/models/models.dart';

void main() {
  late MockStore store;
  late MockGoalRepository goals;
  late MockTaskRepository tasks;
  late MockProgressRepository progress;
  late MockProfileRepository profile;

  setUp(() {
    store = MockStore(clock: () => DateTime(2026, 12, 7, 18)); // a Monday
    goals = MockGoalRepository(store);
    tasks = MockTaskRepository(store);
    progress = MockProgressRepository(store);
    profile = MockProfileRepository(store);
  });

  test('seed has goals, today tasks and 8 onboarding questions', () async {
    expect(await goals.getGoals(), hasLength(5));
    final today = await tasks.getTasksForDate(DateTime(2026, 12, 7));
    expect(today, hasLength(5));
    expect(today.where((t) => t.isCompleted), hasLength(3));
    expect(await profile.getOnboardingQuestions(), hasLength(8));
  });

  test('completing a task updates the goal count', () async {
    final before = (await goals.getGoal('g1'))!.completedTaskCount;
    await tasks.setTaskStatus('t1', TaskStatus.completed);
    expect((await goals.getGoal('g1'))!.completedTaskCount, before + 1);
    await tasks.setTaskStatus('t1', TaskStatus.pending);
    expect((await goals.getGoal('g1'))!.completedTaskCount, before);
  });

  test('AI plan can be generated and saved onto schedule days', () async {
    final goal = await goals.createGoal(
      title: 'Learn Guitar',
      category: GoalCategory.creativity,
      durationDays: 30,
      scheduleDays: {Weekday.mon, Weekday.wed, Weekday.fri},
      minutesPerDay: 20,
      dayPart: DayPart.evening,
    );
    final drafts = await tasks.generateAiPlan(goal.id);
    expect(drafts, isNotEmpty);

    final saved =
        await tasks.saveTasks(goal.id, drafts, source: TaskSource.ai);
    expect(saved, hasLength(drafts.length));
    for (final t in saved) {
      expect([1, 3, 5], contains(t.scheduledDate.weekday));
      expect(t.scheduledDate.isBefore(DateTime(2026, 12, 7)), isFalse);
    }
    final updated = (await goals.getGoal(goal.id))!;
    expect(updated.plannedTaskCount, drafts.length);
    expect(updated.taskSource, TaskSource.ai);
  });

  test('manual drafts auto-schedule across selected days', () async {
    final saved = await tasks.saveTasks(
      'g3',
      const [
        TaskDraft(title: 'A', durationMinutes: 15),
        TaskDraft(title: 'B', durationMinutes: 30),
      ],
      source: TaskSource.manual,
    );
    // g3 runs Mon/Wed/Fri/Sat; from Monday 7 Dec → 7th, 9th.
    expect(saved.map((t) => t.scheduledDate.day), [7, 9]);
  });

  test('goal stats derive from tasks', () async {
    final stats = await progress.getGoalStats('g1');
    expect(stats.completionRate, 0.5); // 1 completed, 1 missed
    expect(stats.tasksDone, 15);
  });
}
