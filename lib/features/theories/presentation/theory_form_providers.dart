import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/calculations/normalization.dart';
import '../../../core/services/service_providers.dart';
import '../../../core/services/theory_validation.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/number_input.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/theory.dart';

@immutable
class TheoryFormState {
  const TheoryFormState({
    required this.type,
    required this.title,
    required this.description,
    required this.ideaDate,
    required this.probability,
    required this.expectedYear,
    required this.expectedMonth,
    required this.deadlinePrecision,
    required this.confirmationCriteria,
    required this.criteria,
    required this.tagsText,
    required this.comparisonType,
    required this.predictedValueText,
    required this.measurementUnit,
    required this.relativeThresholdText,
    required this.absoluteToleranceText,
    required this.rangeMinText,
    required this.rangeMaxText,
    required this.isSaving,
    required this.error,
  });

  factory TheoryFormState.initial({required DateTime now}) {
    return TheoryFormState(
      type: TheoryType.event,
      title: '',
      description: '',
      ideaDate: dateOnly(now),
      probability: 50,
      expectedYear: now.year + 1,
      expectedMonth: 12,
      deadlinePrecision: DeadlinePrecision.year,
      confirmationCriteria: '',
      criteria: const <String>[''],
      tagsText: '',
      comparisonType: null,
      predictedValueText: '',
      measurementUnit: '',
      relativeThresholdText: '',
      absoluteToleranceText: '',
      rangeMinText: '',
      rangeMaxText: '',
      isSaving: false,
      error: null,
    );
  }

  final TheoryType type;
  final String title;
  final String description;
  final DateTime ideaDate;
  final int probability;
  final int expectedYear;
  final int expectedMonth;
  final DeadlinePrecision deadlinePrecision;
  final String confirmationCriteria;
  final List<String> criteria;
  final String tagsText;
  final NumericComparison? comparisonType;
  final String predictedValueText;
  final String measurementUnit;
  final String relativeThresholdText;
  final String absoluteToleranceText;
  final String rangeMinText;
  final String rangeMaxText;
  final bool isSaving;
  final TheoryValidationError? error;

  bool get isNumeric => type == TheoryType.numeric;

  bool get isQualitative => type == TheoryType.qualitative;

  DateTime get deadlineDate => deadlineDateFor(
    expectedYear: expectedYear,
    precision: deadlinePrecision,
    expectedMonth: expectedMonth,
  );

  bool get hasInput =>
      title.trim().isNotEmpty ||
      description.trim().isNotEmpty ||
      tagsText.trim().isNotEmpty ||
      confirmationCriteria.trim().isNotEmpty ||
      criteria.any((String value) => value.trim().isNotEmpty) ||
      predictedValueText.trim().isNotEmpty ||
      measurementUnit.trim().isNotEmpty;

  TheoryFormState copyWith({
    TheoryType? type,
    String? title,
    String? description,
    DateTime? ideaDate,
    int? probability,
    int? expectedYear,
    int? expectedMonth,
    DeadlinePrecision? deadlinePrecision,
    String? confirmationCriteria,
    List<String>? criteria,
    String? tagsText,
    NumericComparison? comparisonType,
    String? predictedValueText,
    String? measurementUnit,
    String? relativeThresholdText,
    String? absoluteToleranceText,
    String? rangeMinText,
    String? rangeMaxText,
    bool? isSaving,
    TheoryValidationError? error,
    bool keepError = false,
  }) {
    return TheoryFormState(
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      ideaDate: ideaDate ?? this.ideaDate,
      probability: probability ?? this.probability,
      expectedYear: expectedYear ?? this.expectedYear,
      expectedMonth: expectedMonth ?? this.expectedMonth,
      deadlinePrecision: deadlinePrecision ?? this.deadlinePrecision,
      confirmationCriteria: confirmationCriteria ?? this.confirmationCriteria,
      criteria: criteria ?? this.criteria,
      tagsText: tagsText ?? this.tagsText,
      comparisonType: comparisonType ?? this.comparisonType,
      predictedValueText: predictedValueText ?? this.predictedValueText,
      measurementUnit: measurementUnit ?? this.measurementUnit,
      relativeThresholdText:
          relativeThresholdText ?? this.relativeThresholdText,
      absoluteToleranceText:
          absoluteToleranceText ?? this.absoluteToleranceText,
      rangeMinText: rangeMinText ?? this.rangeMinText,
      rangeMaxText: rangeMaxText ?? this.rangeMaxText,
      isSaving: isSaving ?? this.isSaving,
      error: keepError ? error : null,
    );
  }

  NewTheory toDraft() {
    final bool numeric = isNumeric;
    final NumericComparison? comparison = numeric ? comparisonType : null;
    return NewTheory(
      title: title,
      description: description,
      type: type,
      ideaDate: ideaDate,
      probability: probability,
      expectedYear: expectedYear,
      expectedMonth: deadlinePrecision == DeadlinePrecision.month
          ? expectedMonth
          : null,
      deadlinePrecision: deadlinePrecision,
      confirmationCriteria: isQualitative ? '' : confirmationCriteria,
      predictedValue: numeric ? parseDecimal(predictedValueText) : null,
      measurementUnit: numeric ? measurementUnit : null,
      comparisonType: comparison,
      relativeAccuracyThreshold: comparison == NumericComparison.relative
          ? parseWholeNumber(relativeThresholdText)
          : null,
      absoluteTolerance: comparison == NumericComparison.absolute
          ? parseDecimal(absoluteToleranceText)
          : null,
      rangeMin: comparison == NumericComparison.range
          ? parseDecimal(rangeMinText)
          : null,
      rangeMax: comparison == NumericComparison.range
          ? parseDecimal(rangeMaxText)
          : null,
      criteria: isQualitative ? criteria : const <String>[],
      tags: splitTagInput(tagsText),
    );
  }
}

class TheoryFormController extends Notifier<TheoryFormState> {
  @override
  TheoryFormState build() => TheoryFormState.initial(now: DateTime.now());

  void reset() => state = TheoryFormState.initial(now: DateTime.now());

  void setType(TheoryType value) => state = state.copyWith(type: value);

  void setTitle(String value) => state = state.copyWith(title: value);

  void setDescription(String value) =>
      state = state.copyWith(description: value);

  void setIdeaDate(DateTime value) =>
      state = state.copyWith(ideaDate: dateOnly(value));

  void setProbability(int value) {
    final int bounded = value < 0 ? 0 : (value > 100 ? 100 : value);
    state = state.copyWith(probability: bounded);
  }

  void setDeadlinePrecision(DeadlinePrecision value) =>
      state = state.copyWith(deadlinePrecision: value);

  void setExpectedYear(String value) {
    final int? parsed = parseWholeNumber(value);
    if (parsed != null) {
      state = state.copyWith(expectedYear: parsed);
    }
  }

  void setExpectedMonth(int value) =>
      state = state.copyWith(expectedMonth: value);

  void setConfirmationCriteria(String value) =>
      state = state.copyWith(confirmationCriteria: value);

  void setTagsText(String value) => state = state.copyWith(tagsText: value);

  void setComparisonType(NumericComparison value) =>
      state = state.copyWith(comparisonType: value);

  void setPredictedValueText(String value) =>
      state = state.copyWith(predictedValueText: value);

  void setMeasurementUnit(String value) =>
      state = state.copyWith(measurementUnit: value);

  void setRelativeThresholdText(String value) =>
      state = state.copyWith(relativeThresholdText: value);

  void setAbsoluteToleranceText(String value) =>
      state = state.copyWith(absoluteToleranceText: value);

  void setRangeMinText(String value) =>
      state = state.copyWith(rangeMinText: value);

  void setRangeMaxText(String value) =>
      state = state.copyWith(rangeMaxText: value);

  void setCriterion(int index, String value) {
    final List<String> next = List<String>.of(state.criteria);
    if (index < 0 || index >= next.length) {
      return;
    }
    next[index] = value;
    state = state.copyWith(criteria: next);
  }

  void addCriterion() =>
      state = state.copyWith(criteria: <String>[...state.criteria, '']);

  void removeCriterion(int index) {
    if (state.criteria.length <= 1) {
      return;
    }
    final List<String> next = List<String>.of(state.criteria)..removeAt(index);
    state = state.copyWith(criteria: next);
  }

  Future<Theory?> save() async {
    if (state.isSaving) {
      return null;
    }
    state = state.copyWith(isSaving: true, keepError: true);
    try {
      final Theory theory = await ref
          .read(theoryServiceProvider)
          .createTheory(state.toDraft());
      state = state.copyWith(isSaving: false, keepError: true);
      return theory;
    } on TheoryValidationException catch (exception) {
      state = state.copyWith(
        isSaving: false,
        error: exception.error,
        keepError: true,
      );
      return null;
    }
  }
}

final NotifierProvider<TheoryFormController, TheoryFormState>
theoryFormProvider =
    NotifierProvider.autoDispose<TheoryFormController, TheoryFormState>(
      TheoryFormController.new,
    );
