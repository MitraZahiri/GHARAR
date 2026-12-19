import 'connection_streak.dart';

/// Index of the question of the day. It depends only on the calendar date,
/// so both partners see the same question without any syncing, and every
/// question comes up once before one repeats.
int questionIndexForDay(DateTime day, int questionCount) {
  if (questionCount <= 0) return 0;
  return calendarDaysBetween(DateTime(1970), day) % questionCount;
}
