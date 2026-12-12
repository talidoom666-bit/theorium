import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_spacing.dart';
import '../../app/themes/app_typography.dart';
import '../../core/utils/dates.dart';
import '../../l10n/app_localizations.dart';
import '../models/tag.dart';
import '../models/theory_summary.dart';
import 'accuracy_text.dart';
import 'status_chip.dart';

class TheoryCard extends StatelessWidget {
  const TheoryCard({super.key, required this.theory, this.onTap});

  final TheorySummary theory;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Material(
      color: palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: BorderSide(color: palette.divider, width: AppSizes.borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      theory.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.blockTitle.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusChip(status: theory.status),
                ],
              ),
              if (theory.isOverdue) ...<Widget>[
                const SizedBox(height: AppSpacing.sm),
                _overdueBadge(l10n, palette),
              ],
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.lg,
                runSpacing: AppSpacing.xs,
                children: <Widget>[
                  _meta(
                    icon: Icons.event_outlined,
                    palette: palette,
                    child: Text(
                      formatDisplayDate(theory.deadlineDate),
                      style: AppTypography.bodySmall.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  _meta(
                    icon: Icons.percent,
                    palette: palette,
                    child: Text(
                      '${theory.probability}${l10n.formProbabilitySuffix}',
                      style: AppTypography.numeric.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  _meta(
                    icon: Icons.my_location_outlined,
                    palette: palette,
                    child: AccuracyText(
                      accuracy: theory.accuracy,
                      style: AppTypography.bodySmall,
                    ),
                  ),
                ],
              ),
              if (theory.tags.isNotEmpty) ...<Widget>[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: theory.tags
                      .map((Tag tag) => _tagChip(tag, palette))
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _overdueBadge(AppLocalizations l10n, AppPalette palette) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(Icons.schedule_outlined, size: 16, color: palette.overdue),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            l10n.deadlineOverdue,
            style: AppTypography.caption.copyWith(
              color: palette.overdue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _meta({
    required IconData icon,
    required AppPalette palette,
    required Widget child,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 16, color: palette.textSecondary),
        const SizedBox(width: AppSpacing.xs),
        child,
      ],
    );
  }

  Widget _tagChip(Tag tag, AppPalette palette) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: palette.surfaceMuted,
        borderRadius: AppRadius.fieldBorder,
      ),
      child: Text(
        tag.name,
        style: AppTypography.caption.copyWith(color: palette.textSecondary),
      ),
    );
  }
}
