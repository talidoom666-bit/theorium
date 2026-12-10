import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_bottom_bar.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomBar(
        currentBranch: navigationShell.currentIndex,
        onBranchSelected: (int index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        onCreatePressed: () => context.push('/theories/new'),
      ),
    );
  }
}
