import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_spacing.dart';
import '../../app/themes/app_typography.dart';
import '../../l10n/app_localizations.dart';

class BannerPlaceholder extends StatelessWidget {
  const BannerPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Container(
      height: AppSizes.bannerHeight,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: palette.surfaceMuted,
        borderRadius: AppRadius.fieldBorder,
        border: Border.all(
          color: palette.divider,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Text(
        l10n.bannerPlaceholder,
        style: AppTypography.caption.copyWith(color: palette.textSecondary),
      ),
    );
  }
}
