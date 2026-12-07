import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock/mock_repositories.dart';
import '../data/repositories/repositories.dart';

/// Wiring point for the data layer. Swap the mock implementations for real
/// ones here (or override these providers in tests / ProviderScope).
///
/// Screens must read data through providers built on these repositories,
/// never from mock data directly.

final mockStoreProvider = Provider<MockStore>((ref) => MockStore());

final goalRepositoryProvider = Provider<GoalRepository>(
  (ref) => MockGoalRepository(ref.watch(mockStoreProvider)),
);

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => MockTaskRepository(ref.watch(mockStoreProvider)),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => MockProfileRepository(ref.watch(mockStoreProvider)),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => MockSettingsRepository(ref.watch(mockStoreProvider)),
);

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => MockProgressRepository(ref.watch(mockStoreProvider)),
);
