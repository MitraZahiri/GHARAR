/// Calendar days from [from] to [to], ignoring the time of day. Uses UTC
/// dates so a 23-hour daylight saving day still counts as one day.
int calendarDaysBetween(DateTime from, DateTime to) =>
    DateTime.utc(
      to.year,
      to.month,
      to.day,
    ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

/// The streak after the couple connected at [now]: unchanged on the same
/// day, one more on the following day, and back to one after a missed day.
int nextStreak({
  required int current,
  required DateTime? last,
  required DateTime now,
}) {
  if (last == null || current < 1) return 1;
  return switch (calendarDaysBetween(last, now)) {
    <= 0 => current,
    1 => current + 1,
    _ => 1,
  };
}

/// The streak to show at [now]. It survives until the end of the day after
/// [last], then reads zero until the couple connects again.
int visibleStreak({
  required int current,
  required DateTime? last,
  required DateTime now,
}) {
  if (last == null) return current;
  return calendarDaysBetween(last, now) <= 1 ? current : 0;
}
