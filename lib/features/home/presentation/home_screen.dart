import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_colors.dart';
import '../../../app/themes/app_spacing.dart';
import '../../../app/themes/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/banner_placeholder.dart';
import '../../../shared/widgets/empty_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          children: <Widget>[
            Text(
              l10n.appTitle,
              style: AppTypography.display.copyWith(color: palette.textPrimary),
            ),
            const SizedBox(height: AppSpacing.lg),
            EmptyState(
              icon: Icons.insights_outlined,
              title: l10n.homeEmptyTitle,
              message: l10n.homeEmptyMessage,
              actionLabel: l10n.homeCreateAction,
              onAction: () => context.push('/theories/new'),
            ),
            const SizedBox(height: AppSpacing.xl),
            const BannerPlaceholder(),
          ],
        ),
      ),
    );
  }
}
