import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_typography.dart';
import '../../core/utils/number_input.dart';
import '../../l10n/app_localizations.dart';

class AccuracyText extends StatelessWidget {
  const AccuracyText({
    super.key,
    required this.accuracy,
    this.style,
    this.color,
  });

  final double? accuracy;
  final TextStyle? style;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double? value = accuracy;
    final String text = value == null
        ? l10n.valueAbsent
        : '${formatPercentValue(value)}${l10n.formProbabilitySuffix}';

    return Text(
      text,
      style: (style ?? AppTypography.numeric).copyWith(
        color: value == null
            ? palette.textSecondary
            : (color ?? palette.textPrimary),
      ),
    );
  }
}
