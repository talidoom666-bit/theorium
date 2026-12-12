import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:theorium/app/themes/app_theme.dart';
import 'package:theorium/features/theories/presentation/theories_list_providers.dart';
import 'package:theorium/features/theories/presentation/theories_screen.dart';
import 'package:theorium/l10n/app_localizations.dart';
import 'package:theorium/shared/models/enums.dart';
import 'package:theorium/shared/models/tag.dart';
import 'package:theorium/shared/models/theory_check.dart';
import 'package:theorium/shared/models/theory_summary.dart';

TheorySummary buildSummary({
  int id = 1,
  String title = 'Ракета долетит до орбиты',
  TheoryStatus status = TheoryStatus.notChecked,
  double? accuracy,
  bool isOverdue = false,
  List<Tag> tags = const <Tag>[],
}) {
  final CheckStatus? checkStatus = switch (status) {
    TheoryStatus.notChecked => null,
    TheoryStatus.fulfilled => CheckStatus.fulfilled,
    TheoryStatus.failed => CheckStatus.failed,
    TheoryStatus.needsClarification => CheckStatus.needsClarification,
  };
  return TheorySummary(
    id: id,
    title: title,
    type: TheoryType.event,
    probability: 80,
    ideaDate: DateTime(2026, 1, 1),
    deadlineDate: DateTime(2026, 12, 31),
    deadlinePrecision: DeadlinePrecision.year,
    expectedYear: 2026,
    expectedMonth: null,
    tags: tags,
    latestCheck: checkStatus == null
        ? null
        : TheoryCheck(
            id: 1,
            theoryId: id,
            checkedAt: DateTime(2026, 6, 1),
            actualEventDate: null,
            actualDescription: '',
            actualValue: null,
            deviationValue: null,
            accuracy: accuracy,
            status: checkStatus,
            deadlineCompliance: DeadlineCompliance.onTime,
            userComment: '',
            evaluatedRevisionId: 1,
          ),
    isOverdue: isOverdue,
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  Widget buildApp(List<TheorySummary> items) {
    return ProviderScope(
      overrides: [
        theorySummariesProvider.overrideWith(
          (Ref ref) => Stream<List<TheorySummary>>.value(items),
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const TheoriesScreen(),
      ),
    );
  }

  Future<void> pumpScreen(
    WidgetTester tester,
    List<TheorySummary> items,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(buildApp(items));
    await tester.pumpAndSettle();
  }

  testWidgets('пустой список показывает пояснение и кнопку создания', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, <TheorySummary>[]);

    expect(find.text('Список теорий пуст'), findsOneWidget);
    expect(find.text('Создать теорию'), findsOneWidget);
  });

  testWidgets('карточка показывает название, статус и точность', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, <TheorySummary>[
      buildSummary(
        status: TheoryStatus.fulfilled,
        accuracy: 95.3,
        tags: const <Tag>[Tag(id: 1, name: 'Космос', normalizedName: 'космос')],
      ),
    ]);

    expect(find.text('Ракета долетит до орбиты'), findsOneWidget);
    expect(find.text('Исполнилось'), findsOneWidget);
    expect(find.text('95.3%'), findsOneWidget);
    expect(find.text('80%'), findsOneWidget);
    expect(find.text('Космос'), findsOneWidget);
  });

  testWidgets('переключатель открывает таблицу со столбцами', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, <TheorySummary>[buildSummary()]);

    expect(find.text('Статус'), findsNothing);

    await tester.tap(find.byIcon(Icons.table_rows_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Название'), findsOneWidget);
    expect(find.text('Дата идеи'), findsOneWidget);
    expect(find.text('Статус'), findsOneWidget);
    expect(find.text('Точность'), findsOneWidget);
  });

  testWidgets('просроченная теория помечена признаком', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, <TheorySummary>[
      buildSummary(status: TheoryStatus.notChecked, isOverdue: true),
    ]);

    expect(find.text('Не проверялось'), findsOneWidget);
    expect(find.text('Просрочено'), findsOneWidget);
  });

  testWidgets('отсутствующая точность показывается прочерком', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester, <TheorySummary>[buildSummary()]);

    expect(find.text('—'), findsOneWidget);
  });
}
