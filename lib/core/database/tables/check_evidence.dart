import 'package:drift/drift.dart';

import '../converters/enum_converters.dart';
import 'theory_checks.dart';

@DataClassName('CheckEvidenceRow')
@TableIndex(name: 'idx_evidence_check', columns: {#checkId})
class CheckEvidence extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get checkId =>
      integer().references(TheoryChecks, #id, onDelete: KeyAction.cascade)();

  TextColumn get evidenceType => text().map(const EvidenceTypeConverter())();

  TextColumn get content => text()();

  TextColumn get createdAt => text()();

  @override
  List<String> get customConstraints => <String>[
    "CHECK (evidence_type IN ('text', 'link'))",
    'CHECK (length(trim(content)) BETWEEN 1 AND 2000)',
  ];
}
