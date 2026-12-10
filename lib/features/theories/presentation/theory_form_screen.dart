import 'package:material_ui/material_ui.dart';

import '../../../app/themes/app_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/empty_state.dart';

class TheoryFormScreen extends StatelessWidget {
  const TheoryFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createTheoryTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          EmptyState(
            icon: Icons.edit_note_outlined,
            title: l10n.createTheoryEmptyTitle,
            message: l10n.createTheoryEmptyMessage,
          ),
        ],
      ),
    );
  }
}
