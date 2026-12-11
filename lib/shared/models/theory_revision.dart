class TheoryRevision {
  const TheoryRevision({
    required this.id,
    required this.theoryId,
    required this.revisionNumber,
    required this.createdAt,
    required this.snapshot,
    required this.changeDescription,
  });

  final int id;
  final int theoryId;
  final int revisionNumber;
  final DateTime createdAt;
  final Map<String, Object?> snapshot;
  final String changeDescription;

  bool get isInitial => revisionNumber == 1;
}
