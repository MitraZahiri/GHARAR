import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/core/utils/connection_streak.dart';

void main() {
  final monday = DateTime(2026, 12, 14, 23, 30);

  group('calendarDaysBetween', () {
    test('counts midnights, not 24-hour blocks', () {
      expect(calendarDaysBetween(monday, DateTime(2026, 12, 15, 0, 5)), 1);
      expect(calendarDaysBetween(monday, DateTime(2026, 12, 14, 1)), 0);
    });

    test('is not thrown off by daylight saving changes', () {
      expect(
        calendarDaysBetween(DateTime(2026, 3, 28), DateTime(2026, 3, 30)),
        2,
      );
    });
  });

  group('nextStreak', () {
    test('starts at one', () {
      expect(nextStreak(current: 0, last: null, now: monday), 1);
    });

    test('stays the same for a second reveal on one day', () {
      expect(
        nextStreak(current: 4, last: DateTime(2026, 12, 14, 8), now: monday),
        4,
      );
    });

    test('grows on the following day', () {
      expect(
        nextStreak(current: 4, last: DateTime(2026, 12, 13, 8), now: monday),
        5,
      );
    });

    test('starts over after a missed day', () {
      expect(
        nextStreak(current: 4, last: DateTime(2026, 12, 12, 8), now: monday),
        1,
      );
    });
  });

  group('visibleStreak', () {
    test('is kept through the next day and then reads zero', () {
      final last = DateTime(2026, 12, 14, 8);
      expect(
        visibleStreak(current: 4, last: last, now: DateTime(2026, 12, 15, 22)),
        4,
      );
      expect(
        visibleStreak(current: 4, last: last, now: DateTime(2026, 12, 16, 1)),
        0,
      );
    });

    test('without a last day, the stored value is shown', () {
      expect(visibleStreak(current: 4, last: null, now: monday), 4);
    });
  });
}
