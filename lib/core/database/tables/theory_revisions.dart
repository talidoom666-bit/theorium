import 'package:drift/drift.dart';

import 'theories.dart';

@DataClassName('TheoryRevisionRow')
@TableIndex(
  name: 'idx_revisions_theory_number',
  columns: {#theoryId, #revisionNumber},
  unique: true,
)
class TheoryRevisions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get theoryId =>
      integer().references(Theories, #id, onDelete: KeyAction.cascade)();

  IntColumn get revisionNumber => integer()();

  TextColumn get createdAt => text()();

  TextColumn get snapshot => text()();

  TextColumn get changeDescription => text().withDefault(const Constant(''))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => <Set<Column<Object>>>[
    <Column<Object>>{theoryId, id},
  ];

  @override
  List<String> get customConstraints => <String>[
    'CHECK (revision_number >= 1)',
  ];
}
