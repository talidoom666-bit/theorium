import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/database/database_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final ProviderContainer container = ProviderContainer();
  await container.read(databaseProvider).customSelect('SELECT 1').getSingle();

  runApp(
    UncontrolledProviderScope(container: container, child: const TheoriumApp()),
  );
}
