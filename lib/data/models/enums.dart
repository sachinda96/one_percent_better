// Shared value types used across models. Kept Flutter-free so the data layer
// does not depend on the UI layer; screens map these to icons/labels.

/// Preferred part of the day for doing tasks.
enum DayPart { morning, afternoon, evening, flexible }

/// Visual category of a goal. The UI maps each to an icon
/// (e.g. language → translate, coding → code, running → directions_run).
enum GoalCategory {
  language,
  coding,
  running,
  reading,
  mindfulness,
  fitness,
  learning,
  creativity,
  career,
  other,
}

enum GoalStatus { active, paused, completed }

enum TaskStatus { pending, completed, missed }

/// Where a goal's tasks came from.
enum TaskSource { ai, manual }

enum ReminderStyle { gentleNudge, standard, strict }

enum MissedTaskBehavior { moveToNextDay, aiReplan }

enum AppThemePreference { light, dark }

enum SubscriptionTier { free, pro }

/// Days of the week, Monday first (matches DateTime.weekday - 1).
enum Weekday { mon, tue, wed, thu, fri, sat, sun }
