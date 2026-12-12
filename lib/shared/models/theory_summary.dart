import 'enums.dart';
import 'tag.dart';
import 'theory_check.dart';

class TheorySummary {
  const TheorySummary({
    required this.id,
    required this.title,
    required this.type,
    required this.probability,
    required this.ideaDate,
    required this.deadlineDate,
    required this.deadlinePrecision,
    required this.expectedYear,
    required this.expectedMonth,
    required this.tags,
    required this.latestCheck,
    required this.isOverdue,
    required this.createdAt,
  });

  final int id;
  final String title;
  final TheoryType type;
  final int probability;
  final DateTime ideaDate;
  final DateTime deadlineDate;
  final DeadlinePrecision deadlinePrecision;
  final int expectedYear;
  final int? expectedMonth;
  final List<Tag> tags;
  final TheoryCheck? latestCheck;
  final bool isOverdue;
  final DateTime createdAt;

  TheoryStatus get status => TheoryStatus.fromCheckStatus(latestCheck?.status);

  double? get accuracy => latestCheck?.accuracy;
}
