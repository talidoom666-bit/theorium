import 'package:drift/drift.dart';

import '../../../shared/models/enums.dart';

class TheoryTypeConverter extends TypeConverter<TheoryType, String> {
  const TheoryTypeConverter();

  @override
  TheoryType fromSql(String fromDb) => TheoryType.fromCode(fromDb);

  @override
  String toSql(TheoryType value) => value.code;
}

class DeadlinePrecisionConverter
    extends TypeConverter<DeadlinePrecision, String> {
  const DeadlinePrecisionConverter();

  @override
  DeadlinePrecision fromSql(String fromDb) =>
      DeadlinePrecision.fromCode(fromDb);

  @override
  String toSql(DeadlinePrecision value) => value.code;
}

class NumericComparisonConverter
    extends TypeConverter<NumericComparison, String> {
  const NumericComparisonConverter();

  @override
  NumericComparison fromSql(String fromDb) =>
      NumericComparison.fromCode(fromDb);

  @override
  String toSql(NumericComparison value) => value.code;
}

class OptionalNumericComparisonConverter
    extends NullAwareTypeConverter<NumericComparison, String> {
  const OptionalNumericComparisonConverter();

  @override
  NumericComparison requireFromSql(String fromDb) =>
      NumericComparison.fromCode(fromDb);

  @override
  String requireToSql(NumericComparison value) => value.code;
}

class CheckStatusConverter extends TypeConverter<CheckStatus, String> {
  const CheckStatusConverter();

  @override
  CheckStatus fromSql(String fromDb) => CheckStatus.fromCode(fromDb);

  @override
  String toSql(CheckStatus value) => value.code;
}

class DeadlineComplianceConverter
    extends TypeConverter<DeadlineCompliance, String> {
  const DeadlineComplianceConverter();

  @override
  DeadlineCompliance fromSql(String fromDb) =>
      DeadlineCompliance.fromCode(fromDb);

  @override
  String toSql(DeadlineCompliance value) => value.code;
}

class EvidenceTypeConverter extends TypeConverter<EvidenceType, String> {
  const EvidenceTypeConverter();

  @override
  EvidenceType fromSql(String fromDb) => EvidenceType.fromCode(fromDb);

  @override
  String toSql(EvidenceType value) => value.code;
}
