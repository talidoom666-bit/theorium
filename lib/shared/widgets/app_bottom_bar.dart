import 'package:material_ui/material_ui.dart';

import '../../app/themes/app_colors.dart';
import '../../app/themes/app_spacing.dart';
import '../../app/themes/app_typography.dart';
import '../../l10n/app_localizations.dart';

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.currentBranch,
    required this.onBranchSelected,
    required this.onCreatePressed,
  });

  final int currentBranch;
  final ValueChanged<int> onBranchSelected;
  final VoidCallback onCreatePressed;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border(
          top: BorderSide(
            color: palette.divider,
            width: AppSizes.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: _NavigationItem(
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home,
                  label: l10n.navHome,
                  selected: currentBranch == 0,
                  onTap: () => onBranchSelected(0),
                ),
              ),
              Expanded(
                child: _NavigationItem(
                  icon: Icons.fact_check_outlined,
                  selectedIcon: Icons.fact_check,
                  label: l10n.navTheories,
                  selected: currentBranch == 1,
                  onTap: () => onBranchSelected(1),
                ),
              ),
              _CreateButton(
                label: l10n.navCreate,
                palette: palette,
                onTap: onCreatePressed,
              ),
              Expanded(
                child: _NavigationItem(
                  icon: Icons.insights_outlined,
                  selectedIcon: Icons.insights,
                  label: l10n.navAnalytics,
                  selected: currentBranch == 2,
                  onTap: () => onBranchSelected(2),
                ),
              ),
              Expanded(
                child: _NavigationItem(
                  icon: Icons.settings_outlined,
                  selectedIcon: Icons.settings,
                  label: l10n.navSettings,
                  selected: currentBranch == 3,
                  onTap: () => onBranchSelected(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppColors.of(context);
    final Color color = selected ? palette.accent : palette.textSecondary;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.fieldBorder,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.minTapTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  selected ? selectedIcon : icon,
                  size: AppSizes.navigationIcon,
                  color: color,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({
    required this.label,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Material(
              color: palette.accent,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  width: AppSizes.createButton,
                  height: AppSizes.createButton,
                  child: Icon(
                    Icons.add,
                    size: 24,
                    color: palette.surface,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.caption.copyWith(color: palette.accent),
            ),
          ],
        ),
      ),
    );
  }
}
