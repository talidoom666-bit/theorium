import '../../shared/models/enums.dart';

String formatIsoDate(DateTime value) {
  final String year = value.year.toString().padLeft(4, '0');
  final String month = value.month.toString().padLeft(2, '0');
  final String day = value.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

DateTime dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

String formatDisplayDate(DateTime value) {
  final String month = value.month.toString().padLeft(2, '0');
  final String day = value.day.toString().padLeft(2, '0');
  return '$day.$month.${value.year}';
}

DateTime lastDayOfMonth(int year, int month) => DateTime(year, month + 1, 0);

DateTime deadlineDateFor({
  required int expectedYear,
  required DeadlinePrecision precision,
  int? expectedMonth,
}) {
  if (precision == DeadlinePrecision.month && expectedMonth != null) {
    return lastDayOfMonth(expectedYear, expectedMonth);
  }
  return DateTime(expectedYear, 12, 31);
}
