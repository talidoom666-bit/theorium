import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_spacing.dart';
import '../../app/themes/app_typography.dart';
import '../../l10n/app_localizations.dart';
import '../models/enums.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final TheoryStatus status;

  IconData get _icon => switch (status) {
    TheoryStatus.fulfilled => Icons.check_circle_outline,
    TheoryStatus.failed => Icons.cancel_outlined,
    TheoryStatus.needsClarification => Icons.help_outline,
    TheoryStatus.notChecked => Icons.radio_button_unchecked,
  };

  String _label(AppLocalizations l10n) => switch (status) {
    TheoryStatus.fulfilled => l10n.statusFulfilled,
    TheoryStatus.failed => l10n.statusFailed,
    TheoryStatus.needsClarification => l10n.statusNeedsClarification,
    TheoryStatus.notChecked => l10n.statusNotChecked,
  };

  Color _color(AppPalette palette) => switch (status) {
    TheoryStatus.fulfilled => palette.success,
    TheoryStatus.failed => palette.failure,
    TheoryStatus.needsClarification => palette.uncertain,
    TheoryStatus.notChecked => palette.neutral,
  };

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final Color color = _color(palette);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: palette.surfaceMuted,
        borderRadius: AppRadius.fieldBorder,
        border: Border.all(color: color, width: AppSizes.borderWidth),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(_icon, size: 16, color: color),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              _label(AppLocalizations.of(context)),
              style: AppTypography.caption.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
