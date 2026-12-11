import 'enums.dart';

class TheoryCheck {
  const TheoryCheck({
    required this.id,
    required this.theoryId,
    required this.checkedAt,
    required this.actualEventDate,
    required this.actualDescription,
    required this.actualValue,
    required this.deviationValue,
    required this.accuracy,
    required this.status,
    required this.deadlineCompliance,
    required this.userComment,
    required this.evaluatedRevisionId,
  });

  final int id;
  final int theoryId;
  final DateTime checkedAt;
  final DateTime? actualEventDate;
  final String actualDescription;
  final double? actualValue;
  final double? deviationValue;
  final double? accuracy;
  final CheckStatus status;
  final DeadlineCompliance deadlineCompliance;
  final String userComment;
  final int evaluatedRevisionId;
}
