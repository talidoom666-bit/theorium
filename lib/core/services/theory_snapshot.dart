import 'dart:convert';

import '../../shared/models/enums.dart';
import '../../shared/models/tag.dart';
import '../../shared/models/theory.dart';
import '../utils/dates.dart';

class TheorySnapshot {
  const TheorySnapshot({
    required this.title,
    required this.description,
    required this.type,
    required this.probability,
    required this.expectedYear,
    required this.expectedMonth,
    required this.deadlinePrecision,
    required this.deadlineDate,
    required this.confirmationCriteria,
    required this.criteria,
    required this.predictedValue,
    required this.measurementUnit,
    required this.comparisonType,
    required this.relativeAccuracyThreshold,
    required this.absoluteTolerance,
    required this.rangeMin,
    required this.rangeMax,
    required this.tags,
  });

  static const List<String> fieldKeys = <String>[
    'title',
    'description',
    'theory_type',
    'probability',
    'expected_year',
    'expected_month',
    'deadline_precision',
    'deadline_date',
    'confirmation_criteria',
    'criteria',
    'predicted_value',
    'measurement_unit',
    'comparison_type',
    'relative_accuracy_threshold',
    'absolute_tolerance',
    'range_min',
    'range_max',
    'tags',
  ];

  factory TheorySnapshot.fromTheory(Theory theory) => TheorySnapshot(
    title: theory.title,
    description: theory.description,
    type: theory.type,
    probability: theory.probability,
    expectedYear: theory.expectedYear,
    expectedMonth: theory.expectedMonth,
    deadlinePrecision: theory.deadlinePrecision,
    deadlineDate: theory.deadlineDate,
    confirmationCriteria: theory.confirmationCriteria,
    criteria: theory.criteria,
    predictedValue: theory.predictedValue,
    measurementUnit: theory.measurementUnit,
    comparisonType: theory.comparisonType,
    relativeAccuracyThreshold: theory.relativeAccuracyThreshold,
    absoluteTolerance: theory.absoluteTolerance,
    rangeMin: theory.rangeMin,
    rangeMax: theory.rangeMax,
    tags: theory.tags.map((Tag tag) => tag.name).toList(),
  );

  factory TheorySnapshot.fromJson(Map<String, Object?> json) => TheorySnapshot(
    title: json['title']! as String,
    description: json['description']! as String,
    type: TheoryType.fromCode(json['theory_type']! as String),
    probability: json['probability']! as int,
    expectedYear: json['expected_year']! as int,
    expectedMonth: json['expected_month'] as int?,
    deadlinePrecision: DeadlinePrecision.fromCode(
      json['deadline_precision']! as String,
    ),
    deadlineDate: DateTime.parse(json['deadline_date']! as String),
    confirmationCriteria: json['confirmation_criteria']! as String,
    criteria: (json['criteria']! as List<Object?>).cast<String>(),
    predictedValue: (json['predicted_value'] as num?)?.toDouble(),
    measurementUnit: json['measurement_unit'] as String?,
    comparisonType: json['comparison_type'] == null
        ? null
        : NumericComparison.fromCode(json['comparison_type']! as String),
    relativeAccuracyThreshold: json['relative_accuracy_threshold'] as int?,
    absoluteTolerance: (json['absolute_tolerance'] as num?)?.toDouble(),
    rangeMin: (json['range_min'] as num?)?.toDouble(),
    rangeMax: (json['range_max'] as num?)?.toDouble(),
    tags: (json['tags']! as List<Object?>).cast<String>(),
  );

  final String title;
  final String description;
  final TheoryType type;
  final int probability;
  final int expectedYear;
  final int? expectedMonth;
  final DeadlinePrecision deadlinePrecision;
  final DateTime deadlineDate;
  final String confirmationCriteria;
  final List<String> criteria;
  final double? predictedValue;
  final String? measurementUnit;
  final NumericComparison? comparisonType;
  final int? relativeAccuracyThreshold;
  final double? absoluteTolerance;
  final double? rangeMin;
  final double? rangeMax;
  final List<String> tags;

  Map<String, Object?> toJson() => <String, Object?>{
    'title': title,
    'description': description,
    'theory_type': type.code,
    'probability': probability,
    'expected_year': expectedYear,
    'expected_month': expectedMonth,
    'deadline_precision': deadlinePrecision.code,
    'deadline_date': formatIsoDate(deadlineDate),
    'confirmation_criteria': confirmationCriteria,
    'criteria': criteria,
    'predicted_value': predictedValue,
    'measurement_unit': measurementUnit,
    'comparison_type': comparisonType?.code,
    'relative_accuracy_threshold': relativeAccuracyThreshold,
    'absolute_tolerance': absoluteTolerance,
    'range_min': rangeMin,
    'range_max': rangeMax,
    'tags': tags,
  };

  String encode() => jsonEncode(toJson());

  static TheorySnapshot decode(String source) =>
      TheorySnapshot.fromJson(jsonDecode(source) as Map<String, Object?>);
}
