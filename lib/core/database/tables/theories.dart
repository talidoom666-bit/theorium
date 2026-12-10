import 'package:drift/drift.dart';

import '../converters/enum_converters.dart';

@DataClassName('TheoryRow')
@TableIndex(name: 'idx_theories_created_at', columns: {#createdAt})
@TableIndex(name: 'idx_theories_idea_date', columns: {#ideaDate})
@TableIndex(name: 'idx_theories_deadline_date', columns: {#deadlineDate})
@TableIndex(name: 'idx_theories_probability', columns: {#probability})
@TableIndex(name: 'idx_theories_type', columns: {#theoryType})
class Theories extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  TextColumn get description => text().withDefault(const Constant(''))();

  TextColumn get theoryType => text().map(const TheoryTypeConverter())();

  TextColumn get ideaDate => text()();

  TextColumn get createdAt => text()();

  TextColumn get updatedAt => text()();

  IntColumn get probability => integer()();

  IntColumn get expectedYear => integer()();

  IntColumn get expectedMonth => integer().nullable()();

  TextColumn get deadlinePrecision =>
      text().map(const DeadlinePrecisionConverter())();

  TextColumn get deadlineDate => text()();

  TextColumn get confirmationCriteria =>
      text().withDefault(const Constant(''))();

  RealColumn get predictedValue => real().nullable()();

  TextColumn get measurementUnit => text().nullable()();

  TextColumn get comparisonType =>
      text().map(const OptionalNumericComparisonConverter()).nullable()();

  IntColumn get relativeAccuracyThreshold => integer().nullable()();

  RealColumn get absoluteTolerance => real().nullable()();

  RealColumn get rangeMin => real().nullable()();

  RealColumn get rangeMax => real().nullable()();

  @override
  List<String> get customConstraints => <String>[
    'CHECK (length(trim(title)) BETWEEN 1 AND 200)',
    'CHECK (probability BETWEEN 0 AND 100)',
    "CHECK (theory_type IN ('event', 'numeric', 'qualitative'))",
    "CHECK (deadline_precision IN ('month', 'year'))",
    'CHECK (expected_year BETWEEN 1900 AND 2200)',
    'CHECK (expected_month IS NULL OR expected_month BETWEEN 1 AND 12)',
    "CHECK (deadline_precision = 'month' OR expected_month IS NULL)",
    "CHECK (comparison_type IS NULL OR comparison_type IN ('exact', 'relative', 'absolute', 'range', 'gte', 'lte'))",
    'CHECK (relative_accuracy_threshold IS NULL OR relative_accuracy_threshold BETWEEN 80 AND 100)',
    'CHECK (absolute_tolerance IS NULL OR absolute_tolerance >= 0)',
    'CHECK (range_min IS NULL OR range_max IS NULL OR range_min <= range_max)',
    "CHECK ((theory_type <> 'numeric' AND comparison_type IS NULL"
        ' AND predicted_value IS NULL AND measurement_unit IS NULL'
        ' AND relative_accuracy_threshold IS NULL AND absolute_tolerance IS NULL'
        ' AND range_min IS NULL AND range_max IS NULL)'
        " OR (theory_type = 'numeric' AND comparison_type IS NOT NULL"
        ' AND predicted_value IS NOT NULL'
        " AND ((comparison_type = 'relative' AND relative_accuracy_threshold IS NOT NULL"
        ' AND predicted_value <> 0)'
        " OR (comparison_type = 'absolute' AND absolute_tolerance IS NOT NULL)"
        " OR (comparison_type = 'range' AND range_min IS NOT NULL"
        ' AND range_max IS NOT NULL)'
        " OR comparison_type IN ('exact', 'gte', 'lte'))))",
  ];
}
