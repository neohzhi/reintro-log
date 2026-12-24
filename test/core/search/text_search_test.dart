import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/search/text_search.dart';

typedef _Item = ({String name, String category});

const _items = <_Item>[
  (name: 'Peanut Butter', category: 'Legumes'),
  (name: 'Peanut-Free Granola', category: 'Grains'),
  (name: 'Almond Butter', category: 'Nuts'),
  (name: 'Butter Chicken', category: 'Meat'),
  (name: 'Jalapeño Poppers', category: 'Vegetables'),
  (name: 'Rice', category: 'Grains'),
  (name: 'White Rice', category: 'Grains'),
  (name: 'Brown Rice', category: 'Grains'),
  (name: 'Egg', category: 'Eggs'),
  (name: 'Eggplant', category: 'Vegetables'),
  (name: 'PFI 1', category: 'Misc'),
  (name: 'Cheese', category: 'Dairy'),
  (name: 'Dairy-free Milk', category: 'Alternatives'),
];

TextSearchIndex<_Item> _index() => TextSearchIndex<_Item>(
  _items,
  names: (i) => [i.name],
  secondaryNames: (i) => [i.category],
);

List<String> _names(List<_Item> hits) => [for (final h in hits) h.name];

void main() {
  group('normalizeSearchText', () {
    test('lower-cases and collapses punctuation and whitespace', () {
      expect(normalizeSearchText('PFI-1 / KKTAR'), 'pfi 1 kktar');
      expect(normalizeSearchText('  Peanut   Butter  '), 'peanut butter');
    });

    test('strips accents, precomposed and decomposed', () {
      expect(normalizeSearchText('Jalapeño'), 'jalapeno');
      expect(normalizeSearchText('Crème Fraîche'), 'creme fraiche');
      expect(normalizeSearchText('cafe\u0301'), 'cafe');
    });

    test('keeps non-Latin letters and digits', () {
      expect(normalizeSearchText('米饭 2'), '米饭 2');
    });

    test('punctuation only becomes empty', () {
      expect(normalizeSearchText(' -- / '), '');
    });
  });

  group('TextSearchIndex.search', () {
    final index = _index();

    test('empty or punctuation-only query returns everything in order', () {
      expect(_names(index.search('')), _items.map((i) => i.name).toList());
      expect(_names(index.search(' -- ')), _items.map((i) => i.name).toList());
    });

    test('ignores punctuation and spacing differences', () {
      expect(_names(index.search('peanut butter')), ['Peanut Butter']);
      expect(_names(index.search('peanut-butter')), ['Peanut Butter']);
      expect(_names(index.search('  PEANUT   butter ')), ['Peanut Butter']);
    });

    test('words can be typed in any order', () {
      expect(_names(index.search('butter peanut')), ['Peanut Butter']);
    });

    test('ignores accents in the query and in the data', () {
      expect(_names(index.search('jalapeno')), ['Jalapeño Poppers']);
      expect(_names(index.search('jalapeño')), ['Jalapeño Poppers']);
    });

    test('ranks starts-with above word-start, ties keep list order', () {
      expect(_names(index.search('butter')), [
        'Butter Chicken',
        'Peanut Butter',
        'Almond Butter',
      ]);
    });

    test('ranks an exact name first, then prefix matches', () {
      expect(_names(index.search('rice')), [
        'Rice',
        'White Rice',
        'Brown Rice',
      ]);
      expect(_names(index.search('egg')), ['Egg', 'Eggplant']);
    });

    test('word-start matches outrank mid-word substring matches', () {
      // "ice" is only inside "Rice"; "rice" at a word start wins elsewhere.
      expect(_names(index.search('ice')), ['Rice', 'White Rice', 'Brown Rice']);
    });

    test('a single character only matches the start of a word', () {
      expect(_names(index.search('e')), ['Egg', 'Eggplant']);
      expect(_names(index.search('r')), ['Rice', 'White Rice', 'Brown Rice']);
    });

    test('matches across spaces ("pfi1" finds "PFI 1")', () {
      expect(_names(index.search('pfi1')), ['PFI 1']);
    });

    test('secondary text (category) matches but ranks below names', () {
      expect(_names(index.search('dairy')), ['Dairy-free Milk', 'Cheese']);
    });

    test('secondary text alone is enough to match', () {
      expect(_names(index.search('legumes')), ['Peanut Butter']);
    });

    test('no match returns an empty list', () {
      expect(index.search('zzz'), isEmpty);
    });

    test('works on an empty index', () {
      final empty = TextSearchIndex<String>(const [], names: (s) => [s]);
      expect(empty.search('x'), isEmpty);
      expect(empty.search(''), isEmpty);
      expect(empty.length, 0);
    });

    test('items without searchable text are skipped, not crashed on', () {
      final odd = TextSearchIndex<String>(const [
        '',
        '--',
        'Okra',
      ], names: (s) => [s]);
      expect(odd.search('okra'), ['Okra']);
      expect(odd.search('-'), ['', '--', 'Okra']); // punctuation-only = all
    });
  });

  group('searchHighlightRanges', () {
    test('highlights the typed word at a word start', () {
      expect(searchHighlightRanges('White Rice', 'rice'), [
        (start: 6, end: 10),
      ]);
    });

    test('highlights each typed word, in any order', () {
      expect(searchHighlightRanges('Peanut Butter', 'butter peanut'), [
        (start: 0, end: 6),
        (start: 7, end: 13),
      ]);
      expect(searchHighlightRanges('Peanut Butter', 'pea but'), [
        (start: 0, end: 3),
        (start: 7, end: 10),
      ]);
    });

    test('highlights across spaces when the query ignores them', () {
      expect(searchHighlightRanges('PFI 1', 'pfi1'), [(start: 0, end: 5)]);
    });

    test('highlights accented text for a plain query', () {
      expect(searchHighlightRanges('Jalapeño Poppers', 'jalapeno'), [
        (start: 0, end: 8),
      ]);
    });

    test('overlapping ranges are merged', () {
      expect(searchHighlightRanges('Rice', 'ric rice'), [(start: 0, end: 4)]);
    });

    test('a single character is not highlighted mid-word', () {
      expect(searchHighlightRanges('Brown', 'r'), isEmpty);
    });

    test('nothing to highlight when the text does not match', () {
      expect(searchHighlightRanges('Dairy', 'xyz'), isEmpty);
      expect(searchHighlightRanges('Dairy', ''), isEmpty);
      expect(searchHighlightRanges('', 'dairy'), isEmpty);
    });

    test('every hit the index returns by name has a visible highlight', () {
      final index = _index();
      for (final query in [
        'butter',
        'rice',
        'egg',
        'jalapeno',
        'pfi1',
        'ice',
      ]) {
        for (final hit in index.search(query)) {
          expect(
            searchHighlightRanges(hit.name, query),
            isNot(isEmpty),
            reason: '"${hit.name}" matched "$query" but nothing is highlighted',
          );
        }
      }
    });
  });
}
