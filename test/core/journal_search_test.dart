import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/core/utils/journal_search.dart';
import 'package:gharar/models/journal_entry_model.dart';

JournalEntryModel _entry(
  String title, {
  String notes = '',
  String mood = '💖',
  List<String> tags = const [],
}) => JournalEntryModel(
  id: title,
  title: title,
  notes: notes,
  authorId: 'user_1',
  authorName: 'Kerem',
  date: DateTime(2026, 12, 1),
  moodEmoji: mood,
  tags: tags,
);

void main() {
  final entries = [
    _entry('İlk aşkımız', notes: 'Galata köprüsü'),
    _entry('Café in Paris', mood: '☕', tags: ['Trip']),
    _entry('Balkonda kahve', mood: '☕'),
  ];

  List<String> titles({String query = '', String? mood}) =>
      searchJournal(
        entries,
        query: query,
        moodEmoji: mood,
      ).map((e) => e.title).toList();

  test('without a filter every memory is kept in order', () {
    expect(titles(query: '   '), entries.map((e) => e.title));
  });

  test('searches title, notes and tags', () {
    expect(titles(query: 'paris'), ['Café in Paris']);
    expect(titles(query: 'galata'), ['İlk aşkımız']);
    expect(titles(query: 'trip'), ['Café in Paris']);
    expect(titles(query: 'winter'), isEmpty);
  });

  test('ignores case and accents, including the Turkish letters', () {
    expect(titles(query: 'ILK ASK'), ['İlk aşkımız']);
    expect(titles(query: 'ilk'), ['İlk aşkımız']);
    expect(titles(query: 'cafe'), ['Café in Paris']);
    expect(titles(query: 'KÖPRÜSÜ'), ['İlk aşkımız']);
  });

  test('combines the mood with the search text', () {
    expect(titles(mood: '☕'), ['Café in Paris', 'Balkonda kahve']);
    expect(titles(mood: '☕', query: 'kahve'), ['Balkonda kahve']);
  });
}
