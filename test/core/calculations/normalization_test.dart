import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/core/calculations/normalization.dart';

void main() {
  test('нормализация приводит тег к единому виду', () {
    expect(normalizeTagName('  SQL  '), 'sql');
    expect(normalizeTagName('Машинное   обучение'), 'машинное обучение');
    expect(normalizeTagName('   '), '');
    expect(normalizeTagName(''), '');
  });

  test('строка тегов разбирается по разделителям', () {
    expect(splitTagInput('космос, прогноз; 2027\nидея'), <String>[
      'космос',
      'прогноз',
      '2027',
      'идея',
    ]);
    expect(splitTagInput('один'), <String>['один']);
    expect(splitTagInput('  '), <String>['']);
  });

  test('повторяющиеся теги удаляются с сохранением первого написания', () {
    final List<NormalizedTag> tags = normalizeTags(<String>[
      'SQL',
      ' sql ',
      'SQL',
      '',
      'Космос',
      'космос',
    ]);

    expect(tags.map((NormalizedTag tag) => tag.name), <String>[
      'SQL',
      'Космос',
    ]);
    expect(tags.map((NormalizedTag tag) => tag.normalizedName), <String>[
      'sql',
      'космос',
    ]);
  });

  test('пробелы внутри тега сводятся к одному', () {
    final List<NormalizedTag> tags = normalizeTags(<String>[
      '  машинное   обучение ',
    ]);

    expect(tags, hasLength(1));
    expect(tags.single.name, 'машинное обучение');
    expect(tags.single.normalizedName, 'машинное обучение');
  });

  test('пустой список тегов даёт пустой результат', () {
    expect(normalizeTags(const <String>[]), isEmpty);
    expect(normalizeTags(<String>['', ' ', '  ']), isEmpty);
  });
}
