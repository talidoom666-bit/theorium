import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/database_provider.dart';
import 'package:theorium/core/services/theory_validation.dart';
import 'package:theorium/features/theories/presentation/theory_form_providers.dart';
import 'package:theorium/shared/models/enums.dart';
import 'package:theorium/shared/models/tag.dart';
import 'package:theorium/shared/models/theory.dart';

void main() {
  late AppDatabase database;
  late ProviderContainer container;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(database)],
    );
    container.listen<TheoryFormState>(
      theoryFormProvider,
      (TheoryFormState? previous, TheoryFormState next) {},
    );
  });

  tearDown(() async {
    container.dispose();
    await database.close();
  });

  TheoryFormController controller() =>
      container.read(theoryFormProvider.notifier);

  test('состояние формы по умолчанию готово к созданию теории', () {
    final TheoryFormState state = container.read(theoryFormProvider);

    expect(state.type, TheoryType.event);
    expect(state.probability, 50);
    expect(state.deadlinePrecision, DeadlinePrecision.year);
    expect(state.deadlineDate.month, 12);
    expect(state.deadlineDate.day, 31);
    expect(state.hasInput, isFalse);
  });

  test('сохранение создаёт теорию и очищает ошибку', () async {
    controller()
      ..setTitle('  Запуск ракеты  ')
      ..setProbability(72)
      ..setExpectedYear('2027')
      ..setTagsText('космос, прогноз');

    final Theory? theory = await controller().save();

    expect(theory, isNotNull);
    expect(theory!.title, 'Запуск ракеты');
    expect(theory.probability, 72);
    expect(theory.expectedYear, 2027);
    expect(theory.deadlineDate, DateTime(2027, 12, 31));
    expect(theory.tags.map((Tag tag) => tag.name), <String>[
      'космос',
      'прогноз',
    ]);
    expect(container.read(theoryFormProvider).error, isNull);
    expect(container.read(theoryFormProvider).isSaving, isFalse);
  });

  test('ошибка валидации попадает в состояние формы', () async {
    controller().setTitle('   ');

    final Theory? theory = await controller().save();
    final TheoryFormState state = container.read(theoryFormProvider);

    expect(theory, isNull);
    expect(state.error, TheoryValidationError.titleLength);
    expect(state.isSaving, isFalse);
  });

  test('правка поля снимает предыдущую ошибку', () async {
    controller().setTitle('   ');
    await controller().save();
    expect(
      container.read(theoryFormProvider).error,
      TheoryValidationError.titleLength,
    );

    controller().setTitle('Название');

    expect(container.read(theoryFormProvider).error, isNull);
  });

  test(
    'числовые параметры попадают в черновик только для числовой теории',
    () async {
      controller()
        ..setTitle('Цена нефти')
        ..setType(TheoryType.numeric)
        ..setComparisonType(NumericComparison.range)
        ..setPredictedValueText('82,5')
        ..setMeasurementUnit('доллар')
        ..setRangeMinText('80')
        ..setRangeMaxText('85');

      final NewTheory draft = container.read(theoryFormProvider).toDraft();

      expect(draft.predictedValue, 82.5);
      expect(draft.comparisonType, NumericComparison.range);
      expect(draft.rangeMin, 80);
      expect(draft.rangeMax, 85);
      expect(draft.measurementUnit, 'доллар');

      controller().setType(TheoryType.event);
      final NewTheory event = container.read(theoryFormProvider).toDraft();

      expect(event.predictedValue, isNull);
      expect(event.comparisonType, isNull);
      expect(event.rangeMin, isNull);
      expect(event.measurementUnit, isNull);
    },
  );

  test('условия качественной теории по порядку', () async {
    controller()
      ..setTitle('Качественный прогноз')
      ..setType(TheoryType.qualitative)
      ..setCriterion(0, 'Первое')
      ..addCriterion()
      ..setCriterion(1, 'Второе');

    expect(container.read(theoryFormProvider).criteria, <String>[
      'Первое',
      'Второе',
    ]);

    controller().removeCriterion(0);

    expect(container.read(theoryFormProvider).criteria, <String>['Второе']);
  });

  test('вероятность ограничивается диапазоном', () {
    controller().setProbability(150);

    expect(container.read(theoryFormProvider).probability, 100);
  });

  test('сброс формы возвращает начальные значения', () {
    controller()
      ..setTitle('Черновик')
      ..setProbability(90);

    controller().reset();
    final TheoryFormState state = container.read(theoryFormProvider);

    expect(state.title, isEmpty);
    expect(state.probability, 50);
    expect(state.error, isNull);
  });
}
