import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/tags.dart';
import '../tables/theories.dart';
import '../tables/theory_criteria.dart';
import '../tables/theory_revisions.dart';
import '../tables/theory_tags.dart';

class TheoryRepository {
  TheoryRepository(this._database);

  final AppDatabase _database;

  Future<T> runInTransaction<T>(Future<T> Function() action) {
    return _database.transaction(action);
  }

  Future<List<TheoryRow>> findTheories() {
    return _database.select(_database.theories).get();
  }

  Stream<List<TheoryRow>> watchTheories() {
    return _database.select(_database.theories).watch();
  }

  Future<TheoryRow?> findTheory(int id) {
    return (_database.select(
      _database.theories,
    )..where((Theories t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertTheory(TheoriesCompanion theory) {
    return _database.into(_database.theories).insert(theory);
  }

  Future<void> updateTheory(int id, TheoriesCompanion changes) {
    return (_database.update(
      _database.theories,
    )..where((Theories t) => t.id.equals(id))).write(changes);
  }

  Future<void> deleteTheory(int id) {
    return (_database.delete(
      _database.theories,
    )..where((Theories t) => t.id.equals(id))).go();
  }

  Future<List<TheoryCriterionRow>> findCriteria(int theoryId) {
    return (_database.select(_database.theoryCriteria)
          ..where((TheoryCriteria c) => c.theoryId.equals(theoryId))
          ..orderBy(<OrderClauseGenerator<TheoryCriteria>>[
            (TheoryCriteria c) => OrderingTerm.asc(c.position),
          ]))
        .get();
  }

  Future<List<TheoryRevisionRow>> findRevisions(int theoryId) {
    return (_database.select(_database.theoryRevisions)
          ..where((TheoryRevisions r) => r.theoryId.equals(theoryId))
          ..orderBy(<OrderClauseGenerator<TheoryRevisions>>[
            (TheoryRevisions r) => OrderingTerm.asc(r.revisionNumber),
          ]))
        .get();
  }

  Future<TheoryRevisionRow?> findRevision(int theoryId, int revisionNumber) {
    return (_database.select(_database.theoryRevisions)..where(
          (TheoryRevisions r) =>
              r.theoryId.equals(theoryId) &
              r.revisionNumber.equals(revisionNumber),
        ))
        .getSingleOrNull();
  }

  Future<int> insertRevision(TheoryRevisionsCompanion revision) {
    return _database.into(_database.theoryRevisions).insert(revision);
  }

  Future<int> nextRevisionNumber(int theoryId) async {
    final Expression<int> maximum = _database.theoryRevisions.revisionNumber
        .max();
    final $TheoryRevisionsTable revisions = _database.theoryRevisions;
    final TypedResult result =
        await (_database.selectOnly(revisions)
              ..addColumns(<Expression<Object>>[maximum])
              ..where(revisions.theoryId.equals(theoryId)))
            .getSingle();
    return (result.read(maximum) ?? 0) + 1;
  }

  Future<void> replaceCriteria(int theoryId, List<String> texts) async {
    await (_database.delete(
      _database.theoryCriteria,
    )..where((TheoryCriteria c) => c.theoryId.equals(theoryId))).go();

    for (int index = 0; index < texts.length; index++) {
      await _database
          .into(_database.theoryCriteria)
          .insert(
            TheoryCriteriaCompanion.insert(
              theoryId: theoryId,
              position: index + 1,
              criterionText: texts[index],
            ),
          );
    }
  }

  Future<List<TagRow>> findTags(int theoryId) async {
    final List<int> tagIds =
        await (_database.selectOnly(_database.theoryTags)
              ..addColumns(<Expression<Object>>[_database.theoryTags.tagId])
              ..where(_database.theoryTags.theoryId.equals(theoryId)))
            .map((TypedResult row) => row.read(_database.theoryTags.tagId)!)
            .get();
    if (tagIds.isEmpty) {
      return <TagRow>[];
    }
    return (_database.select(_database.tags)
          ..where((Tags t) => t.id.isIn(tagIds))
          ..orderBy(<OrderClauseGenerator<Tags>>[
            (Tags t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  Future<TagRow> ensureTag({
    required String name,
    required String normalizedName,
  }) async {
    final TagRow? existing =
        await (_database.select(_database.tags)
              ..where((Tags t) => t.normalizedName.equals(normalizedName)))
            .getSingleOrNull();
    if (existing != null) {
      return existing;
    }

    final int id = await _database
        .into(_database.tags)
        .insert(
          TagsCompanion.insert(
            name: name,
            normalizedName: normalizedName,
            createdAt: DateTime.now().toIso8601String(),
          ),
        );
    return (_database.select(
      _database.tags,
    )..where((Tags t) => t.id.equals(id))).getSingle();
  }

  Future<void> attachTag(int theoryId, int tagId) {
    return _database
        .into(_database.theoryTags)
        .insert(
          TheoryTagsCompanion.insert(theoryId: theoryId, tagId: tagId),
          mode: InsertMode.insertOrIgnore,
        );
  }

  Future<void> detachTags(int theoryId) {
    return (_database.delete(
      _database.theoryTags,
    )..where((TheoryTags t) => t.theoryId.equals(theoryId))).go();
  }

  Future<void> deleteUnusedTags() {
    return _database.customStatement(
      'DELETE FROM tags WHERE id NOT IN (SELECT tag_id FROM theory_tags)',
    );
  }
}
