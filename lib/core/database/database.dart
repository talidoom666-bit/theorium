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
    },
  );
}
