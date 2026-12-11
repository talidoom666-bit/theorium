import 'package:drift/drift.dart' show QueryRow;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/repositories/theory_repository.dart';
import 'package:theorium/core/services/theory_service.dart';
import 'package:theorium/core/services/theory_snapshot.dart';
import 'package:theorium/core/services/theory_validation.dart';
import 'package:theorium/shared/models/enums.dart';
import 'package:theorium/shared/models/theory.dart';

NewTheory buildDraft({
  String title = 'Ракета долетит до орбиты',
  TheoryType type = TheoryType.event,
  int probability = 60,
  int expectedYear = 2027,
  DeadlinePrecision precision = DeadlinePrecision.year,
  int? expectedMonth,
  String description = '',
  NumericComparison? comparisonType,
  double? predictedValue,
  String? measurementUnit,
  int? relativeAccuracyThreshold,
  double? absoluteTolerance,
  double? rangeMin,
  double? rangeMax,
  List<String> criteria = const <String>[],
  List<String> tags = const <String>[],
}) {
  return NewTheory(
    title: title,
    description: description,
    type: type,
    ideaDate: DateTime(2026, 1, 15),
    probability: probability,
    expectedYear: expectedYear,
    expectedMonth: expectedMonth,
    deadlinePrecision: precision,
    predictedValue: predictedValue,
    measurementUnit: measurementUnit,
    comparisonType: comparisonType,
    relativeAccuracyThreshold: relativeAccuracyThreshold,
    absoluteTolerance: absoluteTolerance,
    rangeMin: rangeMin,
    rangeMax: rangeMax,
    criteria: criteria,
    tags: tags,
  );
}

void main() {
  late AppDatabase database;
  late TheoryRepository repository;
  late TheoryService service;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = TheoryRepository(database);
    service = TheoryService(repository);
  });

  tearDown(() => database.close());

  Future<int> countRows(String table) async {
    final QueryRow row = await database
        .customSelect('SELECT COUNT(*) AS cnt FROM $table')
        .getSingle();
    return row.read<int>('cnt');
  }

  test('создание теории сохраняет данные, условия, теги и ревизию', () async {
    final Theory theory = await service.createTheory(
      buildDraft(
        description: '  Подробное описание  ',
        criteria: <String>['  Первое условие ', 'Второе условие'],
        tags: <String>['Космос', ' космос '],
      ),
    );

    expect(theory.id, greaterThan(0));
    expect(theory.title, 'Ракета долетит до орбиты');
    expect(theory.description, 'Подробное описание');
    expect(theory.deadlineDate, DateTime(2027, 12, 31));
    expect(theory.criteria, <String>['Первое условие', 'Второе условие']);
    expect(theory.tags, hasLength(1));
    expect(theory.tags.single.name, 'Космос');

    expect(await countRows('theories'), 1);
    expect(await countRows('theory_criteria'), 2);
    expect(await countRows('tags'), 1);

    final List<TheoryCriterionRow> criteria = await repository.findCriteria(
      theory.id,
    );
    expect(criteria.map((TheoryCriterionRow row) => row.position), <int>[1, 2]);

    final List<TheoryRevisionRow> revisions = await repository.findRevisions(
      theory.id,
    );
    expect(revisions, hasLength(1));
    expect(revisions.single.revisionNumber, 1);
    expect(revisions.single.changeDescription, '');

    final TheorySnapshot snapshot = TheorySnapshot.decode(
      revisions.single.snapshot,
    );
    expect(snapshot.title, 'Ракета долетит до орбиты');
    expect(snapshot.tags, <String>['Космос']);
    expect(snapshot.criteria, <String>['Первое условие', 'Второе условие']);
  });

  test('точность по месяцу даёт последний день месяца', () async {
    final Theory theory = await service.createTheory(
      buildDraft(
        precision: DeadlinePrecision.month,
        expectedYear: 2026,
        expectedMonth: 2,
      ),
    );

    expect(theory.expectedMonth, 2);
    expect(theory.deadlineDate, DateTime(2026, 2, 28));

    final Theory? stored = await service.findTheory(theory.id);
    expect(stored?.deadlineDate, DateTime(2026, 2, 28));
    expect(stored?.expectedMonth, 2);
  });

  test('теги не дублируются между теориями', () async {
    final Theory first = await service.createTheory(
      buildDraft(title: 'Первая теория', tags: <String>['SQL']),
    );
    final Theory second = await service.createTheory(
      buildDraft(title: 'Вторая теория', tags: <String>[' sql ', 'SQL']),
    );

    expect(await countRows('tags'), 1);
    expect(await countRows('theory_tags'), 2);
    expect(first.tags.single.name, 'SQL');
    expect(second.tags.single.name, 'SQL');
    expect(first.tags.single.id, second.tags.single.id);
  });

  test('числовые параметры сохраняются и читаются', () async {
    final Theory theory = await service.createTheory(
      buildDraft(
        title: 'Цена нефти',
        type: TheoryType.numeric,
        comparisonType: NumericComparison.relative,
        predictedValue: 82.5,
        measurementUnit: '  доллар  ',
        relativeAccuracyThreshold: 90,
        absoluteTolerance: 1,
        rangeMin: 10,
        rangeMax: 20,
      ),
    );

    final Theory? stored = await service.findTheory(theory.id);
    expect(stored?.predictedValue, 82.5);
    expect(stored?.measurementUnit, 'доллар');
    expect(stored?.comparisonType, NumericComparison.relative);
    expect(stored?.relativeAccuracyThreshold, 90);
    expect(stored?.absoluteTolerance, isNull);
    expect(stored?.rangeMin, isNull);
    expect(stored?.rangeMax, isNull);
  });

  test('событийная теория не сохраняет числовые параметры', () async {
    final Theory theory = await service.createTheory(
      buildDraft(
        comparisonType: NumericComparison.exact,
        predictedValue: 12,
        rangeMin: 1,
        rangeMax: 2,
      ),
    );

    final Theory? stored = await service.findTheory(theory.id);
    expect(stored?.comparisonType, isNull);
    expect(stored?.predictedValue, isNull);
    expect(stored?.measurementUnit, isNull);
    expect(stored?.rangeMin, isNull);
  });

  test('некорректные данные отклоняются без записи в базу', () async {
    Future<void> expectRejected(
      NewTheory draft,
      TheoryValidationError error,
    ) async {
      await expectLater(
        service.createTheory(draft),
        throwsA(
          isA<TheoryValidationException>().having(
            (TheoryValidationException exception) => exception.error,
            'error',
            error,
          ),
        ),
      );
      expect(await countRows('theories'), 0);
      expect(await countRows('theory_revisions'), 0);
      expect(await countRows('theory_criteria'), 0);
      expect(await countRows('tags'), 0);
    }

    await expectRejected(
      buildDraft(title: '   '),
      TheoryValidationError.titleLength,
    );
    await expectRejected(
      buildDraft(probability: 101),
      TheoryValidationError.probabilityRange,
    );
    await expectRejected(
      buildDraft(expectedYear: 1800),
      TheoryValidationError.yearRange,
    );
    await expectRejected(
      buildDraft(precision: DeadlinePrecision.month),
      TheoryValidationError.monthRange,
    );
    await expectRejected(
      buildDraft(type: TheoryType.numeric, predictedValue: 10),
      TheoryValidationError.numericParametersRequired,
    );
    await expectRejected(
      buildDraft(
        type: TheoryType.numeric,
        comparisonType: NumericComparison.relative,
        predictedValue: 10,
        relativeAccuracyThreshold: 75,
      ),
      TheoryValidationError.relativeThresholdRange,
    );
    await expectRejected(
      buildDraft(
        type: TheoryType.numeric,
        comparisonType: NumericComparison.relative,
        predictedValue: 0,
        relativeAccuracyThreshold: 90,
      ),
      TheoryValidationError.zeroPredictionRelative,
    );
    await expectRejected(
      buildDraft(
        type: TheoryType.numeric,
        comparisonType: NumericComparison.absolute,
        predictedValue: 10,
      ),
      TheoryValidationError.absoluteToleranceRequired,
    );
    await expectRejected(
      buildDraft(
        type: TheoryType.numeric,
        comparisonType: NumericComparison.range,
        predictedValue: 10,
        rangeMin: 20,
        rangeMax: 10,
      ),
      TheoryValidationError.rangeBoundsOrder,
    );
    await expectRejected(
      buildDraft(tags: <String>[List<String>.filled(51, 'а').join()]),
      TheoryValidationError.tagLength,
    );
  });
}
