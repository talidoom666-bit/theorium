import 'package:drift/drift.dart';

import '../converters/enum_converters.dart';
import 'theories.dart';
// ignore: unused_import
import 'theory_revisions.dart';

@DataClassName('TheoryCheckRow')
@TableIndex.sql(
  'CREATE INDEX idx_checks_theory_checked '
  'ON theory_checks (theory_id, checked_at DESC, id DESC)',
)
class TheoryChecks extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get theoryId =>
      integer().references(Theories, #id, onDelete: KeyAction.cascade)();

  TextColumn get checkedAt => text()();

  TextColumn get actualEventDate => text().nullable()();

  TextColumn get actualDescription => text().withDefault(const Constant(''))();

  RealColumn get actualValue => real().nullable()();

  RealColumn get deviationValue => real().nullable()();

  RealColumn get accuracy => real().nullable()();

  TextColumn get status => text().map(const CheckStatusConverter())();

  TextColumn get deadlineCompliance =>
      text().map(const DeadlineComplianceConverter())();

  TextColumn get userComment => text().withDefault(const Constant(''))();

  IntColumn get evaluatedRevisionId => integer()();

  @override
  List<String> get customConstraints => <String>[
    'CHECK (accuracy IS NULL OR accuracy BETWEEN 0 AND 100)',
    "CHECK (status IN ('fulfilled', 'failed', 'needs_clarification'))",
    "CHECK (deadline_compliance IN ('on_time', 'late', 'early', 'unknown'))",
    'FOREIGN KEY (theory_id, evaluated_revision_id)'
        ' REFERENCES theory_revisions (theory_id, id) ON DELETE CASCADE',
  ];
}
