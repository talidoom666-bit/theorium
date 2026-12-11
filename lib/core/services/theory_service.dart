import 'package:drift/drift.dart';

import '../../shared/models/enums.dart';
import '../../shared/models/tag.dart';
import '../../shared/models/theory.dart';
import '../calculations/normalization.dart';
import '../database/database.dart';
import '../database/mappers/theory_mapper.dart';
import '../database/repositories/theory_repository.dart';
import '../utils/dates.dart';
import 'theory_snapshot.dart';
import 'theory_validation.dart';

class TheoryService {
  TheoryService(this._repository);

  final TheoryRepository _repository;

  Future<Theory> createTheory(NewTheory draft) async {
    final _NumericParameters numeric = _numericParameters(draft);
    final String title = draft.title.trim();
    if (title.isEmpty || title.length > 200) {
      throw const TheoryValidationException(TheoryValidationError.titleLength);
    }
    if (draft.probability < 0 || draft.probability > 100) {
      throw const TheoryValidationException(
        TheoryValidationError.probabilityRange,
      );
    }
    if (draft.expectedYear < 1900 || draft.expectedYear > 2200) {
      throw const TheoryValidationException(TheoryValidationError.yearRange);
    }

    final int? expectedMonth = _expectedMonth(draft);
    final List<String> criteria = _criteria(draft.criteria);
    final List<NormalizedTag> tags = _tags(draft.tags);
    final DateTime deadlineDate = deadlineDateFor(
      expectedYear: draft.expectedYear,
      precision: draft.deadlinePrecision,
      expectedMonth: expectedMonth,
    );
    final String? measurementUnit = _measurementUnit(draft.measurementUnit);

    return _repository.runInTransaction(() async {
      final DateTime now = DateTime.now();
      final String moment = now.toIso8601String();
      final int id = await _repository.insertTheory(
        TheoriesCompanion.insert(
          title: title,
          theoryType: draft.type,
          ideaDate: formatIsoDate(dateOnly(draft.ideaDate)),
          createdAt: moment,
          updatedAt: moment,
          probability: draft.probability,
          expectedYear: draft.expectedYear,
          expectedMonth: Value<int?>(expectedMonth),
          deadlinePrecision: draft.deadlinePrecision,
          deadlineDate: formatIsoDate(deadlineDate),
          description: Value<String>(draft.description.trim()),
          confirmationCriteria: Value<String>(
            draft.confirmationCriteria.trim(),
          ),
          predictedValue: Value<double?>(numeric.predictedValue),
          measurementUnit: Value<String?>(measurementUnit),
          comparisonType: Value<NumericComparison?>(numeric.comparisonType),
          relativeAccuracyThreshold: Value<int?>(numeric.relativeThreshold),
          absoluteTolerance: Value<double?>(numeric.absoluteTolerance),
          rangeMin: Value<double?>(numeric.rangeMin),
          rangeMax: Value<double?>(numeric.rangeMax),
        ),
      );

      await _repository.replaceCriteria(id, criteria);

      final List<Tag> storedTags = <Tag>[];
      for (final NormalizedTag tag in tags) {
        final TagRow row = await _repository.ensureTag(
          name: tag.name,
          normalizedName: tag.normalizedName,
        );
        await _repository.attachTag(id, row.id);
        storedTags.add(mapTagRow(row));
      }

      final Theory theory = Theory(
        id: id,
        title: title,
        description: draft.description.trim(),
        type: draft.type,
        ideaDate: dateOnly(draft.ideaDate),
        createdAt: now,
        updatedAt: now,
        probability: draft.probability,
        expectedYear: draft.expectedYear,
        expectedMonth: expectedMonth,
        deadlinePrecision: draft.deadlinePrecision,
        deadlineDate: deadlineDate,
        confirmationCriteria: draft.confirmationCriteria.trim(),
        predictedValue: numeric.predictedValue,
        measurementUnit: measurementUnit,
        comparisonType: numeric.comparisonType,
        relativeAccuracyThreshold: numeric.relativeThreshold,
        absoluteTolerance: numeric.absoluteTolerance,
        rangeMin: numeric.rangeMin,
        rangeMax: numeric.rangeMax,
        criteria: criteria,
        tags: storedTags,
      );

      final int revisionNumber = await _repository.nextRevisionNumber(id);
      await _repository.insertRevision(
        TheoryRevisionsCompanion.insert(
          theoryId: id,
          revisionNumber: revisionNumber,
          createdAt: moment,
          snapshot: TheorySnapshot.fromTheory(theory).encode(),
        ),
      );

      return theory;
    });
  }

  Future<Theory?> findTheory(int id) async {
    final TheoryRow? row = await _repository.findTheory(id);
    if (row == null) {
      return null;
    }
    final List<TheoryCriterionRow> criteria = await _repository.findCriteria(
      id,
    );
    final List<TagRow> tags = await _repository.findTags(id);
    return mapTheoryRow(
      row,
      criteria: criteria
          .map((TheoryCriterionRow criterion) => criterion.criterionText)
          .toList(),
      tags: tags.map(mapTagRow).toList(),
    );
  }

  int? _expectedMonth(NewTheory draft) {
    if (draft.deadlinePrecision == DeadlinePrecision.year) {
      return null;
    }
    final int? month = draft.expectedMonth;
    if (month == null || month < 1 || month > 12) {
      throw const TheoryValidationException(TheoryValidationError.monthRange);
    }
    return month;
  }

  List<String> _criteria(List<String> raw) {
    final List<String> result = <String>[];
    for (final String value in raw) {
      final String text = collapseSpaces(value);
      if (text.isEmpty) {
        continue;
      }
      if (text.length > 500) {
        throw const TheoryValidationException(
          TheoryValidationError.criterionLength,
        );
      }
      result.add(text);
    }
    return result;
  }

  List<NormalizedTag> _tags(List<String> raw) {
    final List<String> expanded = <String>[];
    for (final String value in raw) {
      final List<String> parts = splitTagInput(value);
      if (parts.length > 1) {
        expanded.addAll(parts);
      } else {
        expanded.add(value);
      }
    }
    final List<NormalizedTag> tags = normalizeTags(expanded);
    for (final NormalizedTag tag in tags) {
      if (tag.normalizedName.length > 50) {
        throw const TheoryValidationException(TheoryValidationError.tagLength);
      }
    }
    return tags;
  }

  _NumericParameters _numericParameters(NewTheory draft) {
    if (draft.type != TheoryType.numeric) {
      return const _NumericParameters();
    }
    final NumericComparison? comparison = draft.comparisonType;
    final double? predicted = draft.predictedValue;
    if (comparison == null || predicted == null) {
      throw const TheoryValidationException(
        TheoryValidationError.numericParametersRequired,
      );
    }
    switch (comparison) {
      case NumericComparison.relative:
        final int? threshold = draft.relativeAccuracyThreshold;
        if (threshold == null) {
          throw const TheoryValidationException(
            TheoryValidationError.relativeThresholdRequired,
          );
        }
        if (threshold < 80 || threshold > 100) {
          throw const TheoryValidationException(
            TheoryValidationError.relativeThresholdRange,
          );
        }
        if (predicted == 0) {
          throw const TheoryValidationException(
            TheoryValidationError.zeroPredictionRelative,
          );
        }
        return _NumericParameters(
          comparisonType: comparison,
          predictedValue: predicted,
          relativeThreshold: threshold,
        );
      case NumericComparison.absolute:
        final double? tolerance = draft.absoluteTolerance;
        if (tolerance == null) {
          throw const TheoryValidationException(
            TheoryValidationError.absoluteToleranceRequired,
          );
        }
        if (tolerance < 0) {
          throw const TheoryValidationException(
            TheoryValidationError.absoluteToleranceNegative,
          );
        }
        return _NumericParameters(
          comparisonType: comparison,
          predictedValue: predicted,
          absoluteTolerance: tolerance,
        );
      case NumericComparison.range:
        final double? rangeMin = draft.rangeMin;
        final double? rangeMax = draft.rangeMax;
        if (rangeMin == null || rangeMax == null) {
          throw const TheoryValidationException(
            TheoryValidationError.rangeBoundsRequired,
          );
        }
        if (rangeMin > rangeMax) {
          throw const TheoryValidationException(
            TheoryValidationError.rangeBoundsOrder,
          );
        }
        return _NumericParameters(
          comparisonType: comparison,
          predictedValue: predicted,
          rangeMin: rangeMin,
          rangeMax: rangeMax,
        );
      case NumericComparison.exact:
      case NumericComparison.greaterOrEqual:
      case NumericComparison.lessOrEqual:
        return _NumericParameters(
          comparisonType: comparison,
          predictedValue: predicted,
        );
    }
  }

  String? _measurementUnit(String? value) {
    if (value == null) {
      return null;
    }
    final String unit = collapseSpaces(value);
    return unit.isEmpty ? null : unit;
  }
}

class _NumericParameters {
  const _NumericParameters({
    this.comparisonType,
    this.predictedValue,
    this.relativeThreshold,
    this.absoluteTolerance,
    this.rangeMin,
    this.rangeMax,
  });

  final NumericComparison? comparisonType;
  final double? predictedValue;
  final int? relativeThreshold;
  final double? absoluteTolerance;
  final double? rangeMin;
  final double? rangeMax;
}
