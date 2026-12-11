import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/services/theory_snapshot.dart';
import 'package:theorium/shared/models/enums.dart';
import 'package:theorium/shared/models/tag.dart';
import 'package:theorium/shared/models/theory.dart';

Theory buildEventTheory() => Theory(
  id: 1,
  title: 'Ракета долетит до орбиты',
  description: 'Описание',
  type: TheoryType.event,
  ideaDate: DateTime(2026, 1, 15),
  createdAt: DateTime(2026, 1, 15, 10, 30),
  updatedAt: DateTime(2026, 1, 15, 10, 30),
  probability: 65,
  expectedYear: 2027,
  expectedMonth: 6,
  deadlinePrecision: DeadlinePrecision.month,
  deadlineDate: DateTime(2027, 6, 30),
  confirmationCriteria: 'Официальное сообщение',
  predictedValue: null,
  measurementUnit: null,
  comparisonType: null,
  relativeAccuracyThreshold: null,
  absoluteTolerance: null,
  rangeMin: null,
  rangeMax: null,
  criteria: const <String>['Условие первое'],
  tags: const <Tag>[Tag(id: 2, name: 'Космос', normalizedName: 'космос')],
);

Theory buildNumericTheory() => Theory(
  id: 2,
  title: 'Цена нефти',
  description: '',
  type: TheoryType.numeric,
  ideaDate: DateTime(2026, 2, 1),
  createdAt: DateTime(2026, 2, 1, 9),
  updatedAt: DateTime(2026, 2, 1, 9),
  probability: 40,
  expectedYear: 2026,
  expectedMonth: null,
  deadlinePrecision: DeadlinePrecision.year,
  deadlineDate: DateTime(2026, 12, 31),
  confirmationCriteria: '',
  predictedValue: 82.5,
  measurementUnit: 'доллар',
  comparisonType: NumericComparison.relative,
  relativeAccuracyThreshold: 90,
  absoluteTolerance: null,
  rangeMin: null,
  rangeMax: null,
  criteria: const <String>[],
  tags: const <Tag>[],
);

void main() {
  test('состав ключей снимка совпадает с объявленным перечнем', () {
    final Map<String, Object?> json = TheorySnapshot.fromTheory(
      buildEventTheory(),
    ).toJson();

    expect(json.keys.toList(), TheorySnapshot.fieldKeys);
  });

  test('снимок кодируется и декодируется без потери значений', () {
    final TheorySnapshot snapshot = TheorySnapshot.fromTheory(
      buildNumericTheory(),
    );
    final TheorySnapshot decoded = TheorySnapshot.decode(snapshot.encode());

    expect(decoded.toJson(), snapshot.toJson());
    expect(decoded.predictedValue, 82.5);
    expect(decoded.comparisonType, NumericComparison.relative);
    expect(decoded.relativeAccuracyThreshold, 90);
    expect(decoded.deadlineDate, DateTime(2026, 12, 31));
    expect(decoded.deadlinePrecision, DeadlinePrecision.year);
  });

  test('отсутствующие значения сохраняются как null', () {
    final TheorySnapshot snapshot = TheorySnapshot.fromTheory(
      buildEventTheory(),
    );
    final Map<String, Object?> json = snapshot.toJson();

    expect(json['predicted_value'], isNull);
    expect(json['measurement_unit'], isNull);
    expect(json['comparison_type'], isNull);
    expect(json['expected_month'], 6);

    final TheorySnapshot decoded = TheorySnapshot.decode(snapshot.encode());
    expect(decoded.comparisonType, isNull);
    expect(decoded.absoluteTolerance, isNull);
    expect(decoded.rangeMin, isNull);
    expect(decoded.tags, <String>['Космос']);
    expect(decoded.criteria, <String>['Условие первое']);
    expect(decoded.deadlineDate, DateTime(2027, 6, 30));
  });
}
