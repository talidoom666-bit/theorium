import 'package:drift/drift.dart';

@DataClassName('TagRow')
@TableIndex(
  name: 'idx_tags_normalized',
  columns: {#normalizedName},
  unique: true,
)
class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get normalizedName => text()();

  TextColumn get createdAt => text()();

  @override
  List<String> get customConstraints => <String>[
    'CHECK (length(trim(normalized_name)) BETWEEN 1 AND 50)',
  ];
}
