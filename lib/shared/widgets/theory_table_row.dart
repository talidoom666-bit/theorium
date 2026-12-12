import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_spacing.dart';
import '../../app/themes/app_typography.dart';
import '../../core/utils/dates.dart';
import '../../l10n/app_localizations.dart';
import '../models/theory_summary.dart';
import 'accuracy_text.dart';
import 'status_chip.dart';

abstract final class TheoryTableColumns {
  static const double title = 200;
  static const double ideaDate = 104;
  static const double deadline = 120;
  static const double probability = 112;
  static const double status = 176;
  static const double accuracy = 96;
  static const double total =
      title + ideaDate + deadline + probability + status + accuracy;
}

class TheoryTableHeader extends StatelessWidget {
  const TheoryTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextStyle style = AppTypography.caption.copyWith(
      color: palette.textSecondary,
      fontWeight: FontWeight.w600,
    );

    return Container(
      width: TheoryTableColumns.total,
      color: palette.surfaceMuted,
      child: Row(
        children: <Widget>[
          _cell(TheoryTableColumns.title, Text(l10n.tableTitle, style: style)),
          _cell(
            TheoryTableColumns.ideaDate,
            Text(l10n.tableIdeaDate, style: style),
          ),
          _cell(
            TheoryTableColumns.deadline,
            Text(l10n.tableDeadline, style: style),
          ),
          _cell(
            TheoryTableColumns.probability,
            Text(l10n.tableProbability, style: style),
          ),
          _cell(
            TheoryTableColumns.status,
            Text(l10n.tableStatus, style: style),
          ),
          _cell(
            TheoryTableColumns.accuracy,
            Text(l10n.tableAccuracy, style: style),
          ),
        ],
      ),
    );
  }

  Widget _cell(double width, Widget child) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        child: child,
      ),
    );
  }
}

class TheoryTableRow extends StatelessWidget {
  const TheoryTableRow({super.key, required this.theory, this.onTap});

  final TheorySummary theory;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextStyle valueStyle = AppTypography.bodySmall.copyWith(
      color: palette.textPrimary,
    );

    return Material(
      color: palette.surface,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: TheoryTableColumns.total,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: palette.divider,
                width: AppSizes.borderWidth,
              ),
            ),
          ),
          child: Row(
            children: <Widget>[
              _cell(
                TheoryTableColumns.title,
                Text(
                  theory.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: valueStyle,
                ),
              ),
              _cell(
                TheoryTableColumns.ideaDate,
                Text(
                  formatDisplayDate(theory.ideaDate),
                  style: AppTypography.numeric.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
              ),
              _cell(
                TheoryTableColumns.deadline,
                Row(
                  children: <Widget>[
                    if (theory.isOverdue) ...<Widget>[
                      Icon(
                        Icons.schedule_outlined,
                        size: 14,
                        color: palette.overdue,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    Flexible(
                      child: Text(
                        formatDisplayDate(theory.deadlineDate),
                        style: AppTypography.numeric.copyWith(
                          color: theory.isOverdue
                              ? palette.overdue
                              : palette.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _cell(
                TheoryTableColumns.probability,
                Text(
                  '${theory.probability}${l10n.formProbabilitySuffix}',
                  style: AppTypography.numeric.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
              ),
              _cell(
                TheoryTableColumns.status,
                Align(
                  alignment: Alignment.centerLeft,
                  child: StatusChip(status: theory.status),
                ),
              ),
              _cell(
                TheoryTableColumns.accuracy,
                AccuracyText(
                  accuracy: theory.accuracy,
                  style: AppTypography.numeric,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cell(double width, Widget child) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        child: child,
      ),
    );
  }
}
