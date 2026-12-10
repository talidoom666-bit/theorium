import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/empty_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          EmptyState(
            icon: Icons.settings_outlined,
            title: l10n.settingsEmptyTitle,
            message: l10n.settingsEmptyMessage,
          ),
        ],
      ),
    );
  }
}
