import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/empty_state.dart';

class TheoriesScreen extends StatelessWidget {
  const TheoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navTheories)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          EmptyState(
            icon: Icons.fact_check_outlined,
            title: l10n.theoriesEmptyTitle,
            message: l10n.theoriesEmptyMessage,
          ),
        ],
      ),
    );
  }
}
