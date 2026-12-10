import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/database/database.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => database.close());

  Future<List<String>> namesOf(String type) async {
    final List<QueryRow> rows = await database
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = ? "
          "AND name NOT LIKE 'sqlite_%' ORDER BY name",
          variables: <Variable<Object>>[Variable<String>(type)],
        )
        .get();
    return rows.map((QueryRow row) => row.read<String>('name')).toList();
  }

  Future<int> lastInsertedId() async {
    final QueryRow row = await database
        .customSelect('SELECT last_insert_rowid() AS id')
        .getSingle();
    return row.read<int>('id');
  }

  Future<int> insertTheory({int probability = 50}) async {
    await database.customStatement(
      'INSERT INTO theories (title, theory_type, idea_date, created_at, updated_at, '
      'probability, expected_year, deadline_precision, deadline_date) '
      "VALUES ('Тестовая теория', 'event', '2026-01-01', '2026-01-01T10:00:00+03:00', "
      "'2026-01-01T10:00:00+03:00', ?, 2027, 'year', '2027-12-31')",
      <Object?>[probability],
    );
    return lastInsertedId();
  }

  Future<int> insertRevision(int theoryId) async {
    await database.customStatement(
      'INSERT INTO theory_revisions (theory_id, revision_number, created_at, snapshot) '
      "VALUES (?, 1, '2026-01-01T10:00:00+03:00', '{}')",
      <Object?>[theoryId],
    );
    return lastInsertedId();
  }

  Future<void> insertCheck(int theoryId, int revisionId) {
    return database.customStatement(
      'INSERT INTO theory_checks (theory_id, checked_at, status, deadline_compliance, '
      'evaluated_revision_id) '
      "VALUES (?, '2026-02-01T10:00:00+03:00', 'fulfilled', 'on_time', ?)",
      <Object?>[theoryId, revisionId],
    );
  }

  Future<int> countRows(String table) async {
    final QueryRow row = await database
        .customSelect('SELECT COUNT(*) AS cnt FROM $table')
        .getSingle();
    return row.read<int>('cnt');
  }

  test('создаются девять таблиц и представление', () async {
    expect(
      await namesOf('table'),
      unorderedEquals(<String>[
        'app_settings',
        'bias_assessments',
        'check_evidence',
        'tags',
        'theories',
        'theory_checks',
        'theory_criteria',
        'theory_revisions',
        'theory_tags',
      ]),
    );
    expect(await namesOf('view'), <String>['v_theory_current']);
  });

  test('создаются одиннадцать индексов из модели данных', () async {
    expect(
      await namesOf('index'),
      unorderedEquals(<String>[
        'idx_theories_created_at',
        'idx_theories_idea_date',
        'idx_theories_deadline_date',
        'idx_theories_probability',
        'idx_theories_type',
        'idx_checks_theory_checked',
        'idx_revisions_theory_number',
        'idx_criteria_theory_position',
        'idx_evidence_check',
        'idx_tags_normalized',
        'idx_theory_tags_tag',
      ]),
    );
  });

  test('вероятность вне диапазона отклоняется ограничением', () async {
    await expectLater(insertTheory(probability: 150), throwsA(anything));
    expect(await countRows('theories'), 0);
  });

  test('удаление теории каскадно удаляет ревизии и проверки', () async {
    final int theoryId = await insertTheory();
    final int revisionId = await insertRevision(theoryId);
    await insertCheck(theoryId, revisionId);
    await database.customStatement(
      "INSERT INTO check_evidence (check_id, evidence_type, content, created_at) "
      "VALUES ((SELECT id FROM theory_checks), 'link', 'https://example.org', "
      "'2026-02-01T10:00:00+03:00')",
    );

    await database.customStatement(
      'DELETE FROM theories WHERE id = ?',
      <Object?>[theoryId],
    );

    expect(await countRows('theories'), 0);
    expect(await countRows('theory_revisions'), 0);
    expect(await countRows('theory_checks'), 0);
    expect(await countRows('check_evidence'), 0);
  });

  test('проверка не может ссылаться на ревизию другой теории', () async {
    final int firstTheory = await insertTheory();
    final int secondTheory = await insertTheory();
    final int foreignRevision = await insertRevision(secondTheory);

    await expectLater(
      insertCheck(firstTheory, foreignRevision),
      throwsA(anything),
    );
  });

  test(
    'представление показывает теорию без проверок как непроверенную',
    () async {
      await insertTheory();
      final QueryRow row = await database
          .customSelect(
            'SELECT theory_status, current_check_id, is_overdue FROM v_theory_current',
          )
          .getSingle();

      expect(row.read<String>('theory_status'), 'not_checked');
      expect(row.readNullable<int>('current_check_id'), equals(null));
      expect(row.read<int>('is_overdue'), 0);
    },
  );

  test('представление берёт последнюю проверку теории', () async {
    final int theoryId = await insertTheory();
    final int revisionId = await insertRevision(theoryId);
    await insertCheck(theoryId, revisionId);
    await database.customStatement(
      'UPDATE theory_checks SET checked_at = ?',
      <Object?>['2026-02-01T10:00:00+03:00'],
    );

    final QueryRow row = await database
        .customSelect('SELECT theory_status FROM v_theory_current')
        .getSingle();

    expect(row.read<String>('theory_status'), 'fulfilled');
  });
}
