import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/repositories/check_repository.dart';
import 'package:theorium/core/database/repositories/settings_repository.dart';
import 'package:theorium/core/database/repositories/theory_repository.dart';
import 'package:theorium/shared/models/enums.dart';

void main() {
  late AppDatabase database;
  late TheoryRepository theories;
  late CheckRepository checks;
  late SettingsRepository settings;
  late int sequence;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    theories = TheoryRepository(database);
    checks = CheckRepository(database);
    settings = SettingsRepository(database);
    sequence = 0;
  });

  tearDown(() => database.close());

  Future<int> countRows(String table) async {
    final QueryRow row = await database
        .customSelect('SELECT COUNT(*) AS cnt FROM $table')
        .getSingle();
    return row.read<int>('cnt');
  }

  Future<int> createTheory() {
    sequence += 1;
    return theories.insertTheory(
      TheoriesCompanion.insert(
        title: 'Теория $sequence',
        theoryType: TheoryType.event,
        ideaDate: '2026-01-01',
        createdAt: '2026-01-01T10:00:00+03:00',
        updatedAt: '2026-01-01T10:00:00+03:00',
        probability: 70,
        expectedYear: 2027,
        deadlinePrecision: DeadlinePrecision.year,
        deadlineDate: '2027-12-31',
      ),
    );
  }

  Future<int> createRevision(int theoryId) async {
    final int revisionNumber = await theories.nextRevisionNumber(theoryId);
    return theories.insertRevision(
      TheoryRevisionsCompanion.insert(
        theoryId: theoryId,
        revisionNumber: revisionNumber,
        createdAt: '2026-01-01T10:00:00+03:00',
        snapshot: '{}',
      ),
    );
  }

  Future<int> createCheck(
    int theoryId, {
    String checkedAt = '2026-02-01',
  }) async {
    final int revisionId = await createRevision(theoryId);
    return checks.insertCheck(
      TheoryChecksCompanion.insert(
        theoryId: theoryId,
        checkedAt: '${checkedAt}T10:00:00+03:00',
        status: CheckStatus.fulfilled,
        deadlineCompliance: DeadlineCompliance.onTime,
        evaluatedRevisionId: revisionId,
      ),
    );
  }

  test('теория сохраняется и читается с кодами перечислений', () async {
    final int id = await createTheory();
    final TheoryRow? row = await theories.findTheory(id);

    expect(row?.title, 'Теория 1');
    expect(row?.theoryType, TheoryType.event);
    expect(row?.deadlinePrecision, DeadlinePrecision.year);
    expect(row?.comparisonType, equals(null));
    expect(await theories.findTheories(), hasLength(1));
  });

  test('номер ревизии начинается с единицы и растёт', () async {
    final int theoryId = await createTheory();

    expect(await theories.nextRevisionNumber(theoryId), 1);
    await createRevision(theoryId);
    expect(await theories.nextRevisionNumber(theoryId), 2);
  });

  test('условия качественной теории сохраняются по порядку', () async {
    final int theoryId = await createTheory();
    await theories.replaceCriteria(theoryId, <String>[
      'Первое',
      'Второе',
      'Третье',
    ]);

    final List<TheoryCriterionRow> criteria = await theories.findCriteria(
      theoryId,
    );
    expect(criteria.map((TheoryCriterionRow c) => c.position), <int>[1, 2, 3]);
    expect(criteria.map((TheoryCriterionRow c) => c.criterionText), <String>[
      'Первое',
      'Второе',
      'Третье',
    ]);
  });

  test('теги не дублируются по нормализованному имени', () async {
    final int theoryId = await createTheory();
    final TagRow first = await theories.ensureTag(
      name: 'Космос',
      normalizedName: 'космос',
    );
    final TagRow second = await theories.ensureTag(
      name: 'космос',
      normalizedName: 'космос',
    );

    expect(first.id, second.id);
    expect(first.name, 'Космос');

    await theories.attachTag(theoryId, first.id);
    await theories.attachTag(theoryId, first.id);

    expect(await theories.findTags(theoryId), hasLength(1));
    expect(await countRows('theory_tags'), 1);
  });

  test('неиспользуемый тег удаляется', () async {
    await theories.ensureTag(name: 'Космос', normalizedName: 'космос');

    await theories.deleteUnusedTags();

    expect(await countRows('tags'), 0);
  });

  test('актуальная проверка — последняя по времени', () async {
    final int theoryId = await createTheory();
    await createCheck(theoryId, checkedAt: '2026-02-01');
    await createCheck(theoryId, checkedAt: '2026-03-01');

    final TheoryCheckRow? latest = await checks.findLatestCheck(theoryId);

    expect(latest?.checkedAt, '2026-03-01T10:00:00+03:00');
    expect(await checks.findChecks(theoryId), hasLength(2));
  });

  test('доказательства и оценка подгонки связаны с проверкой', () async {
    final int theoryId = await createTheory();
    final int checkId = await createCheck(theoryId);

    await checks.insertEvidence(
      CheckEvidenceCompanion.insert(
        checkId: checkId,
        evidenceType: EvidenceType.link,
        content: 'https://example.org',
        createdAt: '2026-02-01T10:00:00+03:00',
      ),
    );
    expect(await checks.findEvidence(checkId), hasLength(1));

    await checks.saveBiasAssessment(
      checkId,
      BiasAssessmentsCompanion.insert(
        checkId: checkId,
        methodologyVersion: 'v1',
        createdAt: '2026-02-01T10:00:00+03:00',
      ),
    );
    await checks.saveBiasAssessment(
      checkId,
      BiasAssessmentsCompanion.insert(
        checkId: checkId,
        methodologyVersion: 'v1',
        createdAt: '2026-02-01T10:00:00+03:00',
        meaningChangeScore: const Value<double>(1),
      ),
    );

    final BiasAssessmentRow? assessment = await checks.findBiasAssessment(
      checkId,
    );
    expect(assessment?.meaningChangeScore, 1);
    expect(await countRows('bias_assessments'), 1);
  });

  test('удаление теории удаляет её проверки', () async {
    final int theoryId = await createTheory();
    await createCheck(theoryId);

    await theories.deleteTheory(theoryId);

    expect(await checks.findChecks(theoryId), isEmpty);
    expect(await countRows('theory_checks'), 0);
  });

  test('настройка сохраняется и перезаписывается', () async {
    await settings.writeSetting('theme', 'dark');
    expect((await settings.findSetting('theme'))?.value, 'dark');

    await settings.writeSetting('theme', 'light');

    expect((await settings.findSetting('theme'))?.value, 'light');
    expect(await settings.findSettings(), hasLength(1));
  });
}
