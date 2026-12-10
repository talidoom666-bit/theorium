import 'package:drift/drift.dart';

import 'tags.dart';
import 'theories.dart';

@DataClassName('TheoryTagRow')
@TableIndex(name: 'idx_theory_tags_tag', columns: {#tagId})
class TheoryTags extends Table {
  IntColumn get theoryId =>
      integer().references(Theories, #id, onDelete: KeyAction.cascade)();

  IntColumn get tagId =>
      integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{theoryId, tagId};
}
