import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/theory_summary.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/theory_card.dart';
import '../../../shared/widgets/theory_table_row.dart';
import 'theories_list_providers.dart';

class TheoriesScreen extends ConsumerWidget {
  const TheoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AsyncValue<List<TheorySummary>> theories = ref.watch(
      theorySummariesProvider,
    );
    final TheoriesViewMode mode = ref.watch(theoriesViewModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navTheories),
        actions: <Widget>[
          IconButton(
            tooltip: mode == TheoriesViewMode.cards
                ? l10n.theoriesViewTable
                : l10n.theoriesViewCards,
            icon: Icon(
              mode == TheoriesViewMode.cards
                  ? Icons.table_rows_outlined
                  : Icons.view_agenda_outlined,
            ),
            onPressed: () => ref
                .read(theoriesViewModeProvider.notifier)
                .select(
                  mode == TheoriesViewMode.cards
                      ? TheoriesViewMode.table
                      : TheoriesViewMode.cards,
                ),
          ),
        ],
      ),
      body: theories.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => _empty(
          l10n.theoriesLoadTitle,
          l10n.theoriesLoadErrorMessage,
        ),
        data: (List<TheorySummary> items) {
          if (items.isEmpty) {
            return _empty(
              l10n.theoriesEmptyTitle,
              l10n.theoriesEmptyMessage,
              actionLabel: l10n.homeCreateAction,
              onAction: () => context.push('/theories/new'),
            );
          }
          return mode == TheoriesViewMode.cards
              ? _cards(items)
              : _table(items);
        },
      ),
    );
  }

  Widget _empty(
    String title,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: <Widget>[
        EmptyState(
          icon: Icons.fact_check_outlined,
          title: title,
          message: message,
          actionLabel: actionLabel,
          onAction: onAction,
        ),
      ],
    );
  }

  Widget _cards(List<TheorySummary> items) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      itemCount: items.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: AppSpacing.md),
      itemBuilder: (BuildContext context, int index) =>
          TheoryCard(theory: items[index]),
    );
  }

  Widget _table(List<TheorySummary> items) {
    return ListView(
      padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.xl),
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: SizedBox(
            width: TheoryTableColumns.total,
            child: Column(
              children: <Widget>[
                const TheoryTableHeader(),
                for (final TheorySummary theory in items)
                  TheoryTableRow(theory: theory),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
