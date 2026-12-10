import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database_provider.dart';
import 'check_repository.dart';
import 'settings_repository.dart';
import 'theory_repository.dart';

final Provider<TheoryRepository> theoryRepositoryProvider =
    Provider<TheoryRepository>(
      (Ref ref) => TheoryRepository(ref.watch(databaseProvider)),
    );

final Provider<CheckRepository> checkRepositoryProvider =
    Provider<CheckRepository>(
      (Ref ref) => CheckRepository(ref.watch(databaseProvider)),
    );

final Provider<SettingsRepository> settingsRepositoryProvider =
    Provider<SettingsRepository>(
      (Ref ref) => SettingsRepository(ref.watch(databaseProvider)),
    );
