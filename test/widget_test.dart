import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:theorium/app/app.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/database_provider.dart';
import 'package:theorium/features/home/presentation/home_screen.dart';
import 'package:theorium/features/theories/presentation/theories_list_providers.dart';
import 'package:theorium/features/theories/presentation/theories_screen.dart';
import 'package:theorium/shared/models/theory_summary.dart';
import 'package:theorium/shared/widgets/app_bottom_bar.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => database.close());

  Widget buildApp() {
    return ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        theorySummariesProvider.overrideWith(
          (Ref ref) => Stream<List<TheorySummary>>.value(<TheorySummary>[]),
        ),
      ],
      child: const TheoriumApp(),
    );
  }

  testWidgets('главный экран открывается по умолчанию', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(AppBottomBar), findsOneWidget);
  });

  testWidgets('нижняя навигация открывает раздел теорий', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Теории'));
    await tester.pumpAndSettle();

    expect(find.byType(TheoriesScreen), findsOneWidget);
  });
}
