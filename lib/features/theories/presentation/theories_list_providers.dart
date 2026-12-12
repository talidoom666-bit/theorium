import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/repositories/repository_providers.dart';
import '../../../shared/models/theory_summary.dart';

final StreamProvider<List<TheorySummary>> theorySummariesProvider =
    StreamProvider<List<TheorySummary>>(
      (Ref ref) => ref.watch(theoryRepositoryProvider).watchSummaries(),
    );

enum TheoriesViewMode { cards, table }

class TheoriesViewModeController extends Notifier<TheoriesViewMode> {
  @override
  TheoriesViewMode build() => TheoriesViewMode.cards;

  void select(TheoriesViewMode value) => state = value;
}

final NotifierProvider<TheoriesViewModeController, TheoriesViewMode>
theoriesViewModeProvider =
    NotifierProvider<TheoriesViewModeController, TheoriesViewMode>(
      TheoriesViewModeController.new,
    );
