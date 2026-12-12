double? parseDecimal(String value) {
  final String normalized = value.replaceAll(' ', '').replaceAll(',', '.');
  if (normalized.isEmpty) {
    return null;
  }
  return double.tryParse(normalized);
}

int? parseWholeNumber(String value) {
  final double? parsed = parseDecimal(value);
  if (parsed == null || parsed != parsed.roundToDouble()) {
    return null;
  }
  return parsed.toInt();
}

String formatDecimal(double value) {
  if (value == value.roundToDouble()) {
    return value.toInt().toString();
  }
  return value.toString();
}
