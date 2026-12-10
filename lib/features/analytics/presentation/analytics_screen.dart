import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/empty_state.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAnalytics)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          EmptyState(
            icon: Icons.query_stats_outlined,
            title: l10n.analyticsEmptyTitle,
            message: l10n.analyticsEmptyMessage,
          ),
        ],
      ),
    );
  }
}
