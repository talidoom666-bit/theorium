import 'package:drift/drift.dart';

import 'theories.dart';

@DataClassName('TheoryCriterionRow')
@TableIndex(
  name: 'idx_criteria_theory_position',
  columns: {#theoryId, #position},
  unique: true,
)
class TheoryCriteria extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get theoryId =>
      integer().references(Theories, #id, onDelete: KeyAction.cascade)();

  IntColumn get position => integer()();

  TextColumn get criterionText => text().named('text')();

  @override
  List<String> get customConstraints => <String>[
    'CHECK (position >= 1)',
    'CHECK (length(trim(text)) BETWEEN 1 AND 500)',
  ];
}
