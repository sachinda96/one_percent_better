import '../models/models.dart';

/// Seed data for the mock repositories. Dates are relative to [now] so the
/// app always looks "in progress". Only the mock layer may import this file.
class MockSeed {
  MockSeed(DateTime now) : today = dateOnly(now);

  final DateTime today;

  DateTime _daysAgo(int n) => today.subtract(Duration(days: n));
  DateTime _daysAhead(int n) => today.add(Duration(days: n));

  static const _weekdays5 = {
    Weekday.mon,
    Weekday.tue,
    Weekday.wed,
    Weekday.thu,
    Weekday.fri,
  };
  static const _weekdays4 = {
    Weekday.mon,
    Weekday.wed,
    Weekday.fri,
    Weekday.sat,
  };
  static const _daily = {...Weekday.values};

  List<Goal> goals() => [
        Goal(
          id: 'g1',
          title: 'Learn Spanish',
          category: GoalCategory.language,
          startDate: _daysAgo(11),
          durationDays: 90,
          scheduleDays: _weekdays5,
          minutesPerDay: 30,
          dayPart: DayPart.evening,
          taskSource: TaskSource.ai,
          plannedTaskCount: 64,
          completedTaskCount: 15,
        ),
        Goal(
          id: 'g2',
          title: 'Learn Python',
          category: GoalCategory.coding,
          startDate: _daysAgo(11),
          durationDays: 90,
          scheduleDays: _weekdays5,
          minutesPerDay: 60,
          dayPart: DayPart.evening,
          taskSource: TaskSource.ai,
          plannedTaskCount: 64,
          completedTaskCount: 8,
        ),
        Goal(
          id: 'g3',
          title: 'Run 5K',
          category: GoalCategory.running,
          startDate: _daysAgo(27),
          durationDays: 60,
          scheduleDays: _weekdays4,
          minutesPerDay: 45,
          dayPart: DayPart.morning,
          taskSource: TaskSource.manual,
          plannedTaskCount: 34,
          completedTaskCount: 16,
        ),
        Goal(
          id: 'g4',
          title: 'Read 20 Pages',
          category: GoalCategory.reading,
          startDate: _daysAgo(40),
          durationDays: 90,
          scheduleDays: _daily,
          minutesPerDay: 30,
          dayPart: DayPart.evening,
          taskSource: TaskSource.manual,
          plannedTaskCount: 90,
          completedTaskCount: 41,
        ),
        Goal(
          id: 'g5',
          title: 'Evening Meditation',
          category: GoalCategory.mindfulness,
          startDate: _daysAgo(4),
          durationDays: 30,
          scheduleDays: _daily,
          minutesPerDay: 15,
          dayPart: DayPart.evening,
          taskSource: TaskSource.ai,
          plannedTaskCount: 30,
          completedTaskCount: 5,
        ),
      ];

  List<GoalTask> tasks() => [
        // Today
        GoalTask(
            id: 't1',
            goalId: 'g1',
            title: 'Practice 20 Spanish phrases',
            durationMinutes: 30,
            scheduledDate: today),
        GoalTask(
            id: 't2',
            goalId: 'g2',
            title: 'Build Python dictionary exercise',
            durationMinutes: 45,
            scheduledDate: today),
        GoalTask(
            id: 't3',
            goalId: 'g3',
            title: 'Run 3 km easy pace',
            durationMinutes: 25,
            scheduledDate: today,
            status: TaskStatus.completed,
            completedAt: today),
        GoalTask(
            id: 't4',
            goalId: 'g4',
            title: 'Read 20 pages of Atomic Habits',
            durationMinutes: 20,
            scheduledDate: today,
            status: TaskStatus.completed,
            completedAt: today),
        GoalTask(
            id: 't5',
            goalId: 'g5',
            title: '10-minute breathwork reset',
            durationMinutes: 10,
            scheduledDate: today,
            status: TaskStatus.completed,
            completedAt: today),

        // Learn Spanish: upcoming, missed, completed
        GoalTask(
            id: 't6',
            goalId: 'g1',
            title: 'Master present tense verbs',
            durationMinutes: 30,
            scheduledDate: _daysAhead(2)),
        GoalTask(
            id: 't7',
            goalId: 'g1',
            title: 'Build vocabulary flashcards',
            durationMinutes: 30,
            scheduledDate: _daysAhead(5)),
        GoalTask(
            id: 't8',
            goalId: 'g1',
            title: 'Audio shadowing dialogue',
            durationMinutes: 30,
            scheduledDate: _daysAgo(1),
            status: TaskStatus.missed),
        GoalTask(
            id: 't9',
            goalId: 'g1',
            title: 'Learn 20 essential greetings',
            durationMinutes: 30,
            scheduledDate: _daysAgo(2),
            status: TaskStatus.completed,
            completedAt: _daysAgo(2)),
      ];

  UserProfile profile() => const UserProfile(
        name: 'Sachinda',
        onboardingComplete: true,
        answers: {
          'age': ['25_34'],
          'work_schedule': ['8h'],
          'obstacles': ['phone', 'no_plan'],
          'best_time': ['evening'],
          'task_length': ['30'],
          'days_per_week': ['5'],
          'motivation': ['progress'],
          'focus_area': ['learning'],
        },
      );

  AppSettings settings() => const AppSettings(
        reminderStyle: ReminderStyle.gentleNudge,
        reminderHour: 19,
        reminderMinute: 30,
        theme: AppThemePreference.light,
        languageCode: 'en',
        missedTaskBehavior: MissedTaskBehavior.moveToNextDay,
        subscription: SubscriptionTier.pro,
      );

  ProgressStats progress() => const ProgressStats(
        currentStreakDays: 7,
        bestStreakDays: 14,
        totalTasksCompleted: 48,
        totalMinutesInvested: 1470,
        improvementPercent: 12,
        weeklyCompletions: [4, 3, 5, 4, 3, 2, 3],
        monthlyCompletions: [18, 21, 23, 24],
      );

  static const onboardingQuestions = <OnboardingQuestion>[
    OnboardingQuestion(
      id: 'age',
      title: 'How old are you?',
      summaryLabel: 'Age',
      summaryIconKey: 'person',
      options: [
        OnboardingOption(id: 'under_18', label: 'Under 18'),
        OnboardingOption(id: '18_24', label: '18–24'),
        OnboardingOption(id: '25_34', label: '25–34'),
        OnboardingOption(id: '35_44', label: '35–44'),
        OnboardingOption(id: '45_plus', label: '45+'),
      ],
    ),
    OnboardingQuestion(
      id: 'work_schedule',
      title: 'How many hours do you work or study a day?',
      summaryLabel: 'Work schedule',
      summaryIconKey: 'schedule',
      options: [
        OnboardingOption(id: '4h', label: 'Works 4h/day'),
        OnboardingOption(id: '6h', label: 'Works 6h/day'),
        OnboardingOption(id: '8h', label: 'Works 8h/day'),
        OnboardingOption(id: '10h', label: 'Works 10h+/day'),
        OnboardingOption(id: 'flexible', label: 'Flexible hours'),
      ],
    ),
    OnboardingQuestion(
      id: 'obstacles',
      title: 'What usually stops you from focusing on your goals?',
      subtitle: 'Select all that apply',
      multiSelect: true,
      options: [
        OnboardingOption(
            id: 'phone', label: 'Phone & social media', iconKey: 'smartphone'),
        OnboardingOption(id: 'tired', label: 'Tiredness', iconKey: 'bedtime'),
        OnboardingOption(id: 'no_plan', label: 'No clear plan', iconKey: 'map'),
        OnboardingOption(
            id: 'procrastination',
            label: 'Procrastination',
            iconKey: 'hourglass_empty'),
        OnboardingOption(id: 'family', label: 'Family time', iconKey: 'group'),
        OnboardingOption(id: 'work_stress', label: 'Work stress', iconKey: 'work'),
        OnboardingOption(
            id: 'motivation',
            label: 'Lose motivation',
            iconKey: 'trending_down'),
      ],
    ),
    OnboardingQuestion(
      id: 'best_time',
      title: 'When do you have the most energy?',
      summaryLabel: 'Best time',
      summaryIconKey: 'nights_stay',
      options: [
        OnboardingOption(id: 'morning', label: 'Morning', iconKey: 'wb_sunny'),
        OnboardingOption(
            id: 'afternoon', label: 'Afternoon', iconKey: 'light_mode'),
        OnboardingOption(id: 'evening', label: 'Evening', iconKey: 'nights_stay'),
        OnboardingOption(id: 'flexible', label: 'It varies', iconKey: 'shuffle'),
      ],
    ),
    OnboardingQuestion(
      id: 'task_length',
      title: 'How long can you spend on a task each day?',
      summaryLabel: 'Task length',
      summaryIconKey: 'timer',
      options: [
        OnboardingOption(id: '15', label: '15 min'),
        OnboardingOption(id: '30', label: '30 min'),
        OnboardingOption(id: '45', label: '45 min'),
        OnboardingOption(id: '60', label: '1 hour'),
      ],
    ),
    OnboardingQuestion(
      id: 'days_per_week',
      title: 'How many days a week can you commit?',
      options: [
        OnboardingOption(id: '3', label: '3 days'),
        OnboardingOption(id: '4', label: '4 days'),
        OnboardingOption(id: '5', label: '5 days'),
        OnboardingOption(id: '7', label: 'Every day'),
      ],
    ),
    OnboardingQuestion(
      id: 'motivation',
      title: 'What keeps you motivated?',
      subtitle: 'Select all that apply',
      multiSelect: true,
      options: [
        OnboardingOption(
            id: 'progress', label: 'Seeing progress', iconKey: 'trending_up'),
        OnboardingOption(
            id: 'streaks',
            label: 'Keeping streaks',
            iconKey: 'local_fire_department'),
        OnboardingOption(
            id: 'reminders',
            label: 'Friendly reminders',
            iconKey: 'notifications'),
        OnboardingOption(
            id: 'small_wins', label: 'Small daily wins', iconKey: 'emoji_events'),
      ],
    ),
    OnboardingQuestion(
      id: 'focus_area',
      title: 'What do you want to improve first?',
      options: [
        OnboardingOption(id: 'learning', label: 'Learning', iconKey: 'school'),
        OnboardingOption(
            id: 'health', label: 'Health & fitness', iconKey: 'directions_run'),
        OnboardingOption(id: 'career', label: 'Career', iconKey: 'work'),
        OnboardingOption(
            id: 'mindfulness',
            label: 'Mindfulness',
            iconKey: 'self_improvement'),
        OnboardingOption(
            id: 'creativity', label: 'Creativity', iconKey: 'palette'),
      ],
    ),
  ];
}
