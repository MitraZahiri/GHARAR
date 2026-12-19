import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/core/utils/on_this_day.dart';
import 'package:gharar/models/journal_entry_model.dart';

JournalEntryModel _on(DateTime date) => JournalEntryModel(
  id: date.toIso8601String(),
  title: 'Memory',
  notes: '',
  authorId: 'user_1',
  authorName: 'Kerem',
  date: date,
);

void main() {
  final today = DateTime(2026, 12, 19, 9);

  test('finds the same day in an earlier year', () {
    final entry = _on(DateTime(2024, 12, 19, 22));
    final found = memoryOnThisDay([_on(DateTime(2026, 12, 1)), entry], today);
    expect(found?.entry, entry);
    expect(found?.years, 2);
    expect(found?.months, 0);
  });

  test('also looks back one and six months', () {
    expect(memoryOnThisDay([_on(DateTime(2026, 11, 19))], today)?.months, 1);
    expect(memoryOnThisDay([_on(DateTime(2026, 6, 19))], today)?.months, 6);
    expect(memoryOnThisDay([_on(DateTime(2026, 9, 19))], today), isNull);
  });

  test('months count across New Year', () {
    final january = DateTime(2027, 1, 19);
    expect(memoryOnThisDay([_on(DateTime(2026, 12, 19))], january)?.months, 1);
  });

  test('the oldest memory is chosen', () {
    final oldest = _on(DateTime(2023, 12, 19));
    final found = memoryOnThisDay([
      _on(DateTime(2026, 11, 19)),
      oldest,
      _on(DateTime(2025, 12, 19)),
    ], today);
    expect(found?.entry, oldest);
  });

  test('today and future memories are not flashbacks', () {
    expect(memoryOnThisDay([_on(today)], today), isNull);
    expect(memoryOnThisDay([_on(DateTime(2027, 12, 19))], today), isNull);
  });
}
