import 'connection_streak.dart';

/// A moment worth celebrating: a round number of days or a full year.
class RelationshipMilestone {
  final int count;
  final bool isYears;
  final int daysLeft;

  const RelationshipMilestone.days(this.count, {required this.daysLeft})
    : isYears = false;
  const RelationshipMilestone.years(this.count, {required this.daysLeft})
    : isYears = true;

  bool get isToday => daysLeft == 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RelationshipMilestone &&
          count == other.count &&
          isYears == other.isYears &&
          daysLeft == other.daysLeft;

  @override
  int get hashCode => Object.hash(count, isYears, daysLeft);
}

const _earlyDayCounts = [100, 200, 300, 500, 1000];

/// The closest milestone on or after [now] for a couple together [since].
RelationshipMilestone nextMilestone(DateTime since, DateTime now) {
  final days = calendarDaysBetween(since, now);
  final dayCount = _earlyDayCounts.firstWhere(
    (count) => count >= days,
    orElse: () => (days / 1000).ceil() * 1000,
  );
  final byDays = RelationshipMilestone.days(
    dayCount,
    daysLeft: dayCount - days,
  );

  var years = now.year - since.year;
  if (years < 1) years = 1;
  int daysUntilYear(int year) => calendarDaysBetween(
    now,
    DateTime(since.year + year, since.month, since.day),
  );
  if (daysUntilYear(years) < 0) years++;
  final byYears = RelationshipMilestone.years(
    years,
    daysLeft: daysUntilYear(years),
  );

  return byYears.daysLeft <= byDays.daysLeft ? byYears : byDays;
}
