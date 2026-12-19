import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/core/utils/relationship_milestone.dart';

void main() {
  final since = DateTime(2026, 1, 1);

  test('the first milestone is 100 days', () {
    final next = nextMilestone(since, DateTime(2026, 1, 1, 20));
    expect(next, const RelationshipMilestone.days(100, daysLeft: 100));
  });

  test('a milestone reached today has no days left', () {
    final next = nextMilestone(since, DateTime(2026, 4, 11, 9));
    expect(next, const RelationshipMilestone.days(100, daysLeft: 0));
    expect(next.isToday, isTrue);
  });

  test('whichever comes first wins: a round day count or a year', () {
    expect(
      nextMilestone(since, DateTime(2026, 12, 19)),
      const RelationshipMilestone.years(1, daysLeft: 13),
    );
    expect(
      nextMilestone(since, DateTime(2027, 1, 2)),
      const RelationshipMilestone.days(500, daysLeft: 134),
    );
  });

  test('after 1000 days, every further thousand counts', () {
    // Day 1999 is 2031-06-23; the sixth year comes much later.
    final next = nextMilestone(since, DateTime(2031, 6, 23));
    expect(next, const RelationshipMilestone.days(2000, daysLeft: 1));
  });

  test('a couple from February 29 still gets a yearly milestone', () {
    final next = nextMilestone(DateTime(2024, 2, 29), DateTime(2027, 2, 20));
    expect(next, const RelationshipMilestone.years(3, daysLeft: 9));
  });
}
