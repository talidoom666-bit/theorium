import 'enums.dart';
import 'tag.dart';

class Theory {
  const Theory({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.ideaDate,
    required this.createdAt,
    required this.updatedAt,
    required this.probability,
    required this.expectedYear,
    required this.expectedMonth,
    required this.deadlinePrecision,
    required this.deadlineDate,
    required this.confirmationCriteria,
    required this.predictedValue,
    required this.measurementUnit,
    required this.comparisonType,
    required this.relativeAccuracyThreshold,
    required this.absoluteTolerance,
    required this.rangeMin,
    required this.rangeMax,
    required this.criteria,
    required this.tags,
  });

  final int id;
  final String title;
  final String description;
  final TheoryType type;
  final DateTime ideaDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int probability;
  final int expectedYear;
  final int? expectedMonth;
  final DeadlinePrecision deadlinePrecision;
  final DateTime deadlineDate;
  final String confirmationCriteria;
  final double? predictedValue;
  final String? measurementUnit;
  final NumericComparison? comparisonType;
  final int? relativeAccuracyThreshold;
  final double? absoluteTolerance;
  final double? rangeMin;
  final double? rangeMax;
  final List<String> criteria;
  final List<Tag> tags;
}

class NewTheory {
  const NewTheory({
    required this.title,
    required this.type,
    required this.ideaDate,
    required this.probability,
    required this.expectedYear,
    required this.deadlinePrecision,
    this.description = '',
    this.expectedMonth,
    this.confirmationCriteria = '',
    this.predictedValue,
    this.measurementUnit,
    this.comparisonType,
    this.relativeAccuracyThreshold,
    this.absoluteTolerance,
    this.rangeMin,
    this.rangeMax,
    this.criteria = const <String>[],
    this.tags = const <String>[],
  });

  final String title;
  final String description;
  final TheoryType type;
  final DateTime ideaDate;
  final int probability;
  final int expectedYear;
  final int? expectedMonth;
  final DeadlinePrecision deadlinePrecision;
  final String confirmationCriteria;
  final double? predictedValue;
  final String? measurementUnit;
  final NumericComparison? comparisonType;
  final int? relativeAccuracyThreshold;
  final double? absoluteTolerance;
  final double? rangeMin;
  final double? rangeMax;
  final List<String> criteria;
  final List<String> tags;
}
