class NormalizedTag {
  const NormalizedTag({required this.name, required this.normalizedName});

  final String name;
  final String normalizedName;
}

final RegExp _whitespace = RegExp(r'\s+');
final RegExp _tagSeparators = RegExp(r'[,;\n\r\t]');

String collapseSpaces(String value) {
  final String trimmed = value.trim();
  if (trimmed.isEmpty) {
    return '';
  }
  return trimmed.split(_whitespace).join(' ');
}

String normalizeTagName(String value) => collapseSpaces(value).toLowerCase();

List<String> splitTagInput(String value) =>
    value.split(_tagSeparators).map((String part) => part.trim()).toList();

List<NormalizedTag> normalizeTags(Iterable<String> rawTags) {
  final List<NormalizedTag> result = <NormalizedTag>[];
  final Set<String> seen = <String>{};
  for (final String raw in rawTags) {
    final String name = collapseSpaces(raw);
    if (name.isEmpty) {
      continue;
    }
    final String normalized = name.toLowerCase();
    if (!seen.add(normalized)) {
      continue;
    }
    result.add(NormalizedTag(name: name, normalizedName: normalized));
  }
  return result;
}
