import 'package:drift/drift.dart';

import 'theory_checks.dart';

@DataClassName('BiasAssessmentRow')
class BiasAssessments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get checkId =>
      integer().references(TheoryChecks, #id, onDelete: KeyAction.cascade)();

  RealColumn get meaningChangeScore => real().nullable()();

  RealColumn get ignoredConditionsScore => real().nullable()();

  RealColumn get deadlineExpansionScore => real().nullable()();

  RealColumn get interpretationScore => real().nullable()();

  RealColumn get insufficientEvidenceScore => real().nullable()();

  RealColumn get calculatedScore => real().nullable()();

  TextColumn get methodologyVersion => text()();

  TextColumn get createdAt => text()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => <Set<Column<Object>>>[
    <Column<Object>>{checkId},
  ];

  @override
  List<String> get customConstraints => <String>[
    'CHECK (meaning_change_score IS NULL OR meaning_change_score IN (0, 0.5, 1))',
    'CHECK (ignored_conditions_score IS NULL OR ignored_conditions_score IN (0, 0.5, 1))',
    'CHECK (deadline_expansion_score IS NULL OR deadline_expansion_score IN (0, 0.5, 1))',
    'CHECK (interpretation_score IS NULL OR interpretation_score IN (0, 0.5, 1))',
    'CHECK (insufficient_evidence_score IS NULL OR insufficient_evidence_score IN (0, 0.5, 1))',
    'CHECK (calculated_score IS NULL OR calculated_score BETWEEN 0 AND 100)',
  ];
}
