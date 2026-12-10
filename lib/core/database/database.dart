import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../shared/models/enums.dart';
import 'converters/enum_converters.dart';
import 'tables/app_settings.dart';
import 'tables/bias_assessments.dart';
import 'tables/check_evidence.dart';
import 'tables/tags.dart';
import 'tables/theories.dart';
import 'tables/theory_checks.dart';
import 'tables/theory_criteria.dart';
import 'tables/theory_revisions.dart';
import 'tables/theory_tags.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: <Type>[
    Theories,
    TheoryRevisions,
    TheoryChecks,
    CheckEvidence,
    BiasAssessments,
    TheoryCriteria,
    Tags,
    TheoryTags,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'theorium'));

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (Migrator migrator, int from, int to) async {
      throw UnsupportedError(
        'Schema migration from version $from to $to is not implemented',
      );
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await _createCurrentTheoryView();
    },
  );

  Future<void> _createCurrentTheoryView() {
    return customStatement('''
CREATE VIEW IF NOT EXISTS v_theory_current AS
SELECT
  t.*,
  c.id                 AS current_check_id,
  c.checked_at         AS last_checked_at,
  c.status             AS current_status,
  c.accuracy           AS current_accuracy,
  c.deadline_compliance,
  COALESCE(c.status, 'not_checked') AS theory_status,
  CASE
    WHEN t.deadline_date < date('now')
     AND (c.status IS NULL OR c.status = 'needs_clarification')
    THEN 1 ELSE 0
  END                  AS is_overdue
FROM theories t
LEFT JOIN theory_checks c
  ON c.id = (SELECT id FROM theory_checks
             WHERE theory_id = t.id
             ORDER BY checked_at DESC, id DESC
             LIMIT 1)
''');
  }
}
