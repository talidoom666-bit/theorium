import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/bias_assessments.dart';
import '../tables/check_evidence.dart';
import '../tables/theory_checks.dart';

class CheckRepository {
  CheckRepository(this._database);

  final AppDatabase _database;

  List<OrderClauseGenerator<TheoryChecks>> _byCheckedAtDescending() {
    return <OrderClauseGenerator<TheoryChecks>>[
      (TheoryChecks c) => OrderingTerm.desc(c.checkedAt),
      (TheoryChecks c) => OrderingTerm.desc(c.id),
    ];
  }

  Future<List<TheoryCheckRow>> findChecks(int theoryId) {
    return (_database.select(_database.theoryChecks)
          ..where((TheoryChecks c) => c.theoryId.equals(theoryId))
          ..orderBy(_byCheckedAtDescending()))
        .get();
  }

  Stream<List<TheoryCheckRow>> watchChecks(int theoryId) {
    return (_database.select(_database.theoryChecks)
          ..where((TheoryChecks c) => c.theoryId.equals(theoryId))
          ..orderBy(_byCheckedAtDescending()))
        .watch();
  }

  Future<TheoryCheckRow?> findCheck(int id) {
    return (_database.select(
      _database.theoryChecks,
    )..where((TheoryChecks c) => c.id.equals(id))).getSingleOrNull();
  }

  Future<TheoryCheckRow?> findLatestCheck(int theoryId) {
    return (_database.select(_database.theoryChecks)
          ..where((TheoryChecks c) => c.theoryId.equals(theoryId))
          ..orderBy(_byCheckedAtDescending())
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> insertCheck(TheoryChecksCompanion check) {
    return _database.into(_database.theoryChecks).insert(check);
  }

  Future<void> updateCheck(int id, TheoryChecksCompanion changes) {
    return (_database.update(
      _database.theoryChecks,
    )..where((TheoryChecks c) => c.id.equals(id))).write(changes);
  }

  Future<void> deleteCheck(int id) {
    return (_database.delete(
      _database.theoryChecks,
    )..where((TheoryChecks c) => c.id.equals(id))).go();
  }

  Future<List<CheckEvidenceRow>> findEvidence(int checkId) {
    return (_database.select(_database.checkEvidence)
          ..where((CheckEvidence e) => e.checkId.equals(checkId))
          ..orderBy(<OrderClauseGenerator<CheckEvidence>>[
            (CheckEvidence e) => OrderingTerm.asc(e.id),
          ]))
        .get();
  }

  Future<int> insertEvidence(CheckEvidenceCompanion evidence) {
    return _database.into(_database.checkEvidence).insert(evidence);
  }

  Future<void> deleteEvidence(int id) {
    return (_database.delete(
      _database.checkEvidence,
    )..where((CheckEvidence e) => e.id.equals(id))).go();
  }

  Future<BiasAssessmentRow?> findBiasAssessment(int checkId) {
    return (_database.select(_database.biasAssessments)
          ..where((BiasAssessments a) => a.checkId.equals(checkId)))
        .getSingleOrNull();
  }

  Future<void> saveBiasAssessment(
    int checkId,
    BiasAssessmentsCompanion assessment,
  ) async {
    final BiasAssessmentRow? existing = await findBiasAssessment(checkId);
    if (existing == null) {
      await _database.into(_database.biasAssessments).insert(assessment);
      return;
    }
    await (_database.update(_database.biasAssessments)
          ..where((BiasAssessments a) => a.checkId.equals(checkId)))
        .write(assessment);
  }

  Future<void> deleteBiasAssessment(int checkId) {
    return (_database.delete(
      _database.biasAssessments,
    )..where((BiasAssessments a) => a.checkId.equals(checkId))).go();
  }
}
