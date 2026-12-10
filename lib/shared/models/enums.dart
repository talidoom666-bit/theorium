enum TheoryType { event, numeric, qualitative }

enum DeadlinePrecision { month, year }

enum NumericComparison {
  exact,
  relative,
  absolute,
  range,
  greaterOrEqual,
  lessOrEqual,
}

enum CheckStatus { fulfilled, failed, needsClarification }

enum DeadlineCompliance { onTime, late, early, unknown }

enum EvidenceType { text, link }
