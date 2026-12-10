import 'package:drift/drift.dart';

import '../../../shared/models/enums.dart';

class TheoryTypeConverter extends TypeConverter<TheoryType, String> {
  const TheoryTypeConverter();

  @override
  TheoryType fromSql(String fromDb) => switch (fromDb) {
    'event' => TheoryType.event,
    'numeric' => TheoryType.numeric,
    'qualitative' => TheoryType.qualitative,
    _ => throw ArgumentError.value(fromDb, 'theory_type'),
  };

  @override
  String toSql(TheoryType value) => switch (value) {
    TheoryType.event => 'event',
    TheoryType.numeric => 'numeric',
    TheoryType.qualitative => 'qualitative',
  };
}

class DeadlinePrecisionConverter
    extends TypeConverter<DeadlinePrecision, String> {
  const DeadlinePrecisionConverter();

  @override
  DeadlinePrecision fromSql(String fromDb) => switch (fromDb) {
    'month' => DeadlinePrecision.month,
    'year' => DeadlinePrecision.year,
    _ => throw ArgumentError.value(fromDb, 'deadline_precision'),
  };

  @override
  String toSql(DeadlinePrecision value) => switch (value) {
    DeadlinePrecision.month => 'month',
    DeadlinePrecision.year => 'year',
  };
}

class NumericComparisonConverter
    extends TypeConverter<NumericComparison, String> {
  const NumericComparisonConverter();

  @override
  NumericComparison fromSql(String fromDb) => switch (fromDb) {
    'exact' => NumericComparison.exact,
    'relative' => NumericComparison.relative,
    'absolute' => NumericComparison.absolute,
    'range' => NumericComparison.range,
    'gte' => NumericComparison.greaterOrEqual,
    'lte' => NumericComparison.lessOrEqual,
    _ => throw ArgumentError.value(fromDb, 'comparison_type'),
  };

  @override
  String toSql(NumericComparison value) => switch (value) {
    NumericComparison.exact => 'exact',
    NumericComparison.relative => 'relative',
    NumericComparison.absolute => 'absolute',
    NumericComparison.range => 'range',
    NumericComparison.greaterOrEqual => 'gte',
    NumericComparison.lessOrEqual => 'lte',
  };
}

class OptionalNumericComparisonConverter
    extends NullAwareTypeConverter<NumericComparison, String> {
  const OptionalNumericComparisonConverter();

  @override
  NumericComparison requireFromSql(String fromDb) =>
      const NumericComparisonConverter().fromSql(fromDb);

  @override
  String requireToSql(NumericComparison value) =>
      const NumericComparisonConverter().toSql(value);
}

class CheckStatusConverter extends TypeConverter<CheckStatus, String> {
  const CheckStatusConverter();

  @override
  CheckStatus fromSql(String fromDb) => switch (fromDb) {
    'fulfilled' => CheckStatus.fulfilled,
    'failed' => CheckStatus.failed,
    'needs_clarification' => CheckStatus.needsClarification,
    _ => throw ArgumentError.value(fromDb, 'status'),
  };

  @override
  String toSql(CheckStatus value) => switch (value) {
    CheckStatus.fulfilled => 'fulfilled',
    CheckStatus.failed => 'failed',
    CheckStatus.needsClarification => 'needs_clarification',
  };
}

class DeadlineComplianceConverter
    extends TypeConverter<DeadlineCompliance, String> {
  const DeadlineComplianceConverter();

  @override
  DeadlineCompliance fromSql(String fromDb) => switch (fromDb) {
    'on_time' => DeadlineCompliance.onTime,
    'late' => DeadlineCompliance.late,
    'early' => DeadlineCompliance.early,
    'unknown' => DeadlineCompliance.unknown,
    _ => throw ArgumentError.value(fromDb, 'deadline_compliance'),
  };

  @override
  String toSql(DeadlineCompliance value) => switch (value) {
    DeadlineCompliance.onTime => 'on_time',
    DeadlineCompliance.late => 'late',
    DeadlineCompliance.early => 'early',
    DeadlineCompliance.unknown => 'unknown',
  };
}

class EvidenceTypeConverter extends TypeConverter<EvidenceType, String> {
  const EvidenceTypeConverter();

  @override
  EvidenceType fromSql(String fromDb) => switch (fromDb) {
    'text' => EvidenceType.text,
    'link' => EvidenceType.link,
    _ => throw ArgumentError.value(fromDb, 'evidence_type'),
  };

  @override
  String toSql(EvidenceType value) => switch (value) {
    EvidenceType.text => 'text',
    EvidenceType.link => 'link',
  };
}
