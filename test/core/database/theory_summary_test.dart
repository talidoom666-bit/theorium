import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/database/database.dart';
import 'package:theorium/core/database/repositories/check_repository.dart';
import 'package:theorium/core/database/repositories/theory_repository.dart';
import 'package:theorium/shared/models/enums.dart';
import 'package:theorium/shared/models/tag.dart';
import 'package:theorium/shared/models/theory_summary.dart';

void main() {
  late AppDatabase database;
  late TheoryRepository theories;
  late CheckRepository checks;
  late int sequence;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    theories = TheoryRepository(database);
    checks = CheckRepository(database);
    sequence = 0;
  });

  tearDown(() => database.close());

  Future<int> createTheory({
    String deadlineDate = '2027-12-31',
    String createdAt = '2026-01-01T10:00:00+03:00',
  }) {
    sequence += 1;
    return theories.insertTheory(
      TheoriesCompanion.insert(
        title: 'Теория $sequence',
        theoryType: TheoryType.event,
        ideaDate: '2026-01-01',
        createdAt: createdAt,
        updatedAt: createdAt,
        probability: 70,
        expectedYear: 2027,
        deadlinePrecision: DeadlinePrecision.year,
        deadlineDate: deadlineDate,
      ),
    );
  }

  Future<int> createCheck(
    int theoryId, {
    required String checkedAt,
    CheckStatus status = CheckStatus.fulfilled,
    double? accuracy,
  }) async {
    final int revisionId = await theories.insertRevision(
      TheoryRevisionsCompanion.insert(
        theoryId: theoryId,
        revisionNumber: await theories.nextRevisionNumber(theoryId),
        createdAt: '2026-01-01T10:00:00+03:00',
        snapshot: '{}',
      ),
    );
    return checks.insertCheck(
      TheoryChecksCompanion.insert(
        theoryId: theoryId,
        checkedAt: checkedAt,
        status: status,
        deadlineCompliance: DeadlineCompliance.onTime,
        evaluatedRevisionId: revisionId,
        accuracy: Value<double?>(accuracy),
      ),
    );
  }

  Future<int> attachTag(int theoryId, String name) async {
    final TagRow tag = await theories.ensureTag(
      name: name,
      normalizedName: name.toLowerCase(),
    );
    await theories.attachTag(theoryId, tag.id);
    return tag.id;
  }

  test('пустая база даёт пустой список', () async {
    expect(await theories.watchSummaries().first, isEmpty);
  });

  test('новая теория имеет статус «не проверялось» и пустую точность', () async {
    await createTheory();

    final List<TheorySummary> summaries = await theories.watchSummaries(
      today: DateTime(2026, 6, 1),
    ).first;

    expect(summaries, hasLength(1));
    expect(summaries.single.status, TheoryStatus.notChecked);
    expect(summaries.single.accuracy, null);
    expect(summaries.single.tags, isEmpty);
    expect(summaries.single.isOverdue, isFalse);
  });

  test('список упорядочен от новых к старым', () async {
    await createTheory(createdAt: '2026-01-01T10:00:00+03:00');
    await createTheory(createdAt: '2026-03-01T10:00:00+03:00');
    await createTheory(createdAt: '2026-02-01T10:00:00+03:00');

    final List<TheorySummary> summaries = await theories.watchSummaries().first;

    expect(summaries.map((TheorySummary item) => item.title), <String>[
      'Теория 2',
      'Теория 3',
      'Теория 1',
    ]);
  });

  test('актуальной считается проверка с последней датой', () async {
    final int theoryId = await createTheory();
    await createCheck(
      theoryId,
      checkedAt: '2026-02-01T10:00:00+03:00',
      accuracy: 40,
    );
    await createCheck(
      theoryId,
      checkedAt: '2026-04-01T10:00:00+03:00',
      status: CheckStatus.failed,
      accuracy: 20,
    );

    final TheorySummary summary = (await theories.watchSummaries().first).single;

    expect(summary.status, TheoryStatus.failed);
    expect(summary.accuracy, 20);
  });

  test('теги не дублируются при нескольких проверках', () async {
    final int theoryId = await createTheory();
    await createCheck(theoryId, checkedAt: '2026-02-01T10:00:00+03:00');
    await createCheck(theoryId, checkedAt: '2026-03-01T10:00:00+03:00');
    await attachTag(theoryId, 'Космос');
    await attachTag(theoryId, 'Экономика');

    final TheorySummary summary = (await theories.watchSummaries().first).single;

    expect(
      summary.tags.map((Tag tag) => tag.name).toList(),
      <String>['Космос', 'Экономика'],
    );
  });

  test('срок сегодня не считается просроченным', () async {
    await createTheory(deadlineDate: '2026-06-01');

    final TheorySummary summary = (await theories.watchSummaries(
      today: DateTime(2026, 6, 1),
    ).first).single;

    expect(summary.isOverdue, isFalse);
  });

  test('прошедший срок без результата даёт просрочку', () async {
    final int theoryId = await createTheory(deadlineDate: '2026-05-31');
    await createCheck(
      theoryId,
      checkedAt: '2026-05-20T10:00:00+03:00',
      status: CheckStatus.needsClarification,
    );

    final TheorySummary summary = (await theories.watchSummaries(
      today: DateTime(2026, 6, 1),
    ).first).single;

    expect(summary.status, TheoryStatus.needsClarification);
    expect(summary.isOverdue, isTrue);
  });

  test('полученный результат снимает признак просрочки', () async {
    final int theoryId = await createTheory(deadlineDate: '2026-05-31');
    await createCheck(
      theoryId,
      checkedAt: '2026-06-05T10:00:00+03:00',
      status: CheckStatus.fulfilled,
    );

    final TheorySummary summary = (await theories.watchSummaries(
      today: DateTime(2026, 6, 10),
    ).first).single;

    expect(summary.isOverdue, isFalse);
  });
}
