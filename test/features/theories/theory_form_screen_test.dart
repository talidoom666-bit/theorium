import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:theorium/app/themes/app_theme.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/database_provider.dart';
import 'package:theorium/features/theories/presentation/theory_form_screen.dart';
import 'package:theorium/l10n/app_localizations.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => database.close());

  Widget buildApp() {
    return ProviderScope(
      overrides: [databaseProvider.overrideWithValue(database)],
      child: MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const TheoryFormScreen(),
      ),
    );
  }

  Future<void> pumpForm(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();
  }

  testWidgets('форма показывает основные поля создания теории', (
    WidgetTester tester,
  ) async {
    await pumpForm(tester);

    expect(find.text('Название'), findsOneWidget);
    expect(find.text('Вероятность исполнения'), findsOneWidget);
    expect(find.text('Ожидаемый срок'), findsOneWidget);
    expect(find.text('Ключевые слова'), findsOneWidget);
    expect(find.text('Сохранить'), findsOneWidget);
  });

  testWidgets('сохранение без названия показывает ошибку', (
    WidgetTester tester,
  ) async {
    await pumpForm(tester);

    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();

    expect(
      find.text('Название должно содержать от 1 до 200 символов'),
      findsWidgets,
    );
  });

  testWidgets('качественная теория показывает список условий', (
    WidgetTester tester,
  ) async {
    await pumpForm(tester);

    expect(find.text('Добавить условие'), findsNothing);

    await tester.tap(find.text('Качественная'));
    await tester.pumpAndSettle();

    expect(find.text('Добавить условие'), findsOneWidget);
    expect(find.text('Условие 1'), findsOneWidget);
  });

  testWidgets('числовая теория показывает параметры сравнения', (
    WidgetTester tester,
  ) async {
    await pumpForm(tester);

    await tester.tap(find.text('Числовая'));
    await tester.pumpAndSettle();

    expect(find.text('Параметры числовой теории'), findsOneWidget);
    expect(find.text('Прогнозируемое значение'), findsOneWidget);
    expect(find.text('Единица измерения'), findsOneWidget);
  });
}
