import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/models/special_date_model.dart';

SpecialDateModel _date(String category, DateTime date) => SpecialDateModel(
  id: '$category-$date',
  titleEn: 'x',
  titleTr: 'x',
  date: date,
  category: category,
  icon: '🎉',
);

void main() {
  final today = DateTime(2026, 12, 19, 18);

  test('anniversaries, birthdays and milestones come back every year', () {
    for (final category in ['Anniversary', 'Birthday', 'Milestone']) {
      final past = _date(category, DateTime(2020, 12, 18));
      expect(past.daysUntilFrom(today), 364, reason: category);
      expect(_date(category, DateTime(2020, 12, 19)).daysUntilFrom(today), 0);
    }
  });

  test('trips and date nights happen once', () {
    for (final category in ['Trip', 'Date Night']) {
      expect(_date(category, DateTime(2028, 1, 1)).daysUntilFrom(today), 378);
      expect(_date(category, DateTime(2026, 12, 16)).daysUntilFrom(today), -3);
    }
  });

  test('upcoming dates come first, then the past, latest first', () {
    final dates = [
      _date('Trip', DateTime(2026, 11, 1)),
      _date('Trip', DateTime(2026, 12, 18)),
      _date('Anniversary', DateTime(2020, 3, 1)),
      _date('Date Night', DateTime(2026, 12, 20)),
    ];
    final sorted = SpecialDateModel.sortedByUpcoming(dates, today);
    expect(sorted, [dates[3], dates[2], dates[1], dates[0]]);
  });

  test('an unknown category is treated as an anniversary', () {
    expect(SpecialDateCategory.fromKey('???'), SpecialDateCategory.anniversary);
  });
}
