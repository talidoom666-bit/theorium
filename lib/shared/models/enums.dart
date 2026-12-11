enum TheoryType {
  event('event'),
  numeric('numeric'),
  qualitative('qualitative');

  const TheoryType(this.code);

  final String code;

  static TheoryType fromCode(String code) => TheoryType.values.firstWhere(
    (TheoryType value) => value.code == code,
    orElse: () => throw ArgumentError.value(code, 'theory_type'),
  );
}

enum DeadlinePrecision {
  month('month'),
  year('year');

  const DeadlinePrecision(this.code);

  final String code;

  static DeadlinePrecision fromCode(String code) =>
      DeadlinePrecision.values.firstWhere(
        (DeadlinePrecision value) => value.code == code,
        orElse: () => throw ArgumentError.value(code, 'deadline_precision'),
      );
}

enum NumericComparison {
  exact('exact'),
  relative('relative'),
  absolute('absolute'),
  range('range'),
  greaterOrEqual('gte'),
  lessOrEqual('lte');

  const NumericComparison(this.code);

  final String code;

  static NumericComparison fromCode(String code) =>
      NumericComparison.values.firstWhere(
        (NumericComparison value) => value.code == code,
        orElse: () => throw ArgumentError.value(code, 'comparison_type'),
      );
}

enum CheckStatus {
  fulfilled('fulfilled'),
  failed('failed'),
  needsClarification('needs_clarification');

  const CheckStatus(this.code);

  final String code;

  static CheckStatus fromCode(String code) => CheckStatus.values.firstWhere(
    (CheckStatus value) => value.code == code,
    orElse: () => throw ArgumentError.value(code, 'status'),
  );
}

enum TheoryStatus {
  notChecked('not_checked'),
  fulfilled('fulfilled'),
  failed('failed'),
  needsClarification('needs_clarification');

  const TheoryStatus(this.code);

  final String code;

  static TheoryStatus fromCheckStatus(CheckStatus? status) => switch (status) {
    null => TheoryStatus.notChecked,
    CheckStatus.fulfilled => TheoryStatus.fulfilled,
    CheckStatus.failed => TheoryStatus.failed,
    CheckStatus.needsClarification => TheoryStatus.needsClarification,
  };
}

enum DeadlineCompliance {
  onTime('on_time'),
  late('late'),
  early('early'),
  unknown('unknown');

  const DeadlineCompliance(this.code);

  final String code;

  static DeadlineCompliance fromCode(String code) =>
      DeadlineCompliance.values.firstWhere(
        (DeadlineCompliance value) => value.code == code,
        orElse: () => throw ArgumentError.value(code, 'deadline_compliance'),
      );
}

enum EvidenceType {
  text('text'),
  link('link');

  const EvidenceType(this.code);

  final String code;

  static EvidenceType fromCode(String code) => EvidenceType.values.firstWhere(
    (EvidenceType value) => value.code == code,
    orElse: () => throw ArgumentError.value(code, 'evidence_type'),
  );
}
