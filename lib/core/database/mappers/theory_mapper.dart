import 'dart:convert';

import '../../../shared/models/enums.dart';
import '../../../shared/models/tag.dart';
import '../../../shared/models/theory.dart';
import '../../../shared/models/theory_check.dart';
import '../../../shared/models/theory_revision.dart';
import '../../../shared/models/theory_summary.dart';
import '../database.dart';

Tag mapTagRow(TagRow row) =>
    Tag(id: row.id, name: row.name, normalizedName: row.normalizedName);

Theory mapTheoryRow(
  TheoryRow row, {
  List<String> criteria = const <String>[],
  List<Tag> tags = const <Tag>[],
}) {
  return Theory(
    id: row.id,
    title: row.title,
    description: row.description,
    type: row.theoryType,
    ideaDate: DateTime.parse(row.ideaDate),
    createdAt: DateTime.parse(row.createdAt),
    updatedAt: DateTime.parse(row.updatedAt),
    probability: row.probability,
    expectedYear: row.expectedYear,
    expectedMonth: row.expectedMonth,
    deadlinePrecision: row.deadlinePrecision,
    deadlineDate: DateTime.parse(row.deadlineDate),
    confirmationCriteria: row.confirmationCriteria,
    predictedValue: row.predictedValue,
    measurementUnit: row.measurementUnit,
    comparisonType: row.comparisonType,
    relativeAccuracyThreshold: row.relativeAccuracyThreshold,
    absoluteTolerance: row.absoluteTolerance,
    rangeMin: row.rangeMin,
    rangeMax: row.rangeMax,
    criteria: criteria,
    tags: tags,
  );
}

TheoryCheck mapCheckRow(TheoryCheckRow row) {
  final String? actualEventDate = row.actualEventDate;
  return TheoryCheck(
    id: row.id,
    theoryId: row.theoryId,
    checkedAt: DateTime.parse(row.checkedAt),
    actualEventDate: actualEventDate == null
        ? null
        : DateTime.parse(actualEventDate),
    actualDescription: row.actualDescription,
    actualValue: row.actualValue,
    deviationValue: row.deviationValue,
    accuracy: row.accuracy,
    status: row.status,
    deadlineCompliance: row.deadlineCompliance,
    userComment: row.userComment,
    evaluatedRevisionId: row.evaluatedRevisionId,
  );
}

TheorySummary mapTheorySummary(
  TheoryRow row, {
  TheoryCheckRow? latestCheck,
  List<Tag> tags = const <Tag>[],
  required DateTime today,
}) {
  final DateTime deadlineDate = DateTime.parse(row.deadlineDate);
  final bool isOverdue =
      deadlineDate.isBefore(today) &&
      (latestCheck == null ||
          latestCheck.status == CheckStatus.needsClarification);
  return TheorySummary(
    id: row.id,
    title: row.title,
    type: row.theoryType,
    probability: row.probability,
    ideaDate: DateTime.parse(row.ideaDate),
    deadlineDate: deadlineDate,
    deadlinePrecision: row.deadlinePrecision,
    expectedYear: row.expectedYear,
    expectedMonth: row.expectedMonth,
    tags: tags,
    latestCheck: latestCheck == null ? null : mapCheckRow(latestCheck),
    isOverdue: isOverdue,
    createdAt: DateTime.parse(row.createdAt),
  );
}

TheoryRevision mapRevisionRow(TheoryRevisionRow row) {
  return TheoryRevision(
    id: row.id,
    theoryId: row.theoryId,
    revisionNumber: row.revisionNumber,
    createdAt: DateTime.parse(row.createdAt),
    snapshot: decodeSnapshot(row.snapshot),
    changeDescription: row.changeDescription,
  );
}

Map<String, Object?> decodeSnapshot(String source) {
  final Object? decoded = jsonDecode(source);
  return decoded is Map<String, Object?> ? decoded : <String, Object?>{};
}
