enum TheoryValidationError {
  titleLength,
  probabilityRange,
  yearRange,
  monthRange,
  numericParametersRequired,
  relativeThresholdRequired,
  relativeThresholdRange,
  zeroPredictionRelative,
  absoluteToleranceRequired,
  absoluteToleranceNegative,
  rangeBoundsRequired,
  rangeBoundsOrder,
  criterionLength,
  tagLength,
}

class TheoryValidationException implements Exception {
  const TheoryValidationException(this.error);

  final TheoryValidationError error;

  @override
  String toString() => 'TheoryValidationException: ${error.name}';
}
