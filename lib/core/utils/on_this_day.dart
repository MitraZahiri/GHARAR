import '../../models/journal_entry_model.dart';

/// A memory written on this calendar day some [years] or [months] ago;
/// exactly one of the two is above zero.
typedef MemoryFlashback = ({JournalEntryModel entry, int years, int months});

const _monthsWorthRecalling = {1, 6};

/// The oldest memory from this day in an earlier year, or from one or six
/// months ago. Null when there is none.
MemoryFlashback? memoryOnThisDay(
  List<JournalEntryModel> entries,
  DateTime today,
) {
  MemoryFlashback? oldest;
  for (final entry in entries) {
    final date = entry.date;
    if (date.day != today.day) continue;
    final monthsAgo = (today.year - date.year) * 12 + today.month - date.month;
    if (monthsAgo <= 0) continue;
    final isFullYear = monthsAgo % 12 == 0;
    if (!isFullYear && !_monthsWorthRecalling.contains(monthsAgo)) continue;
    if (oldest != null && !date.isBefore(oldest.entry.date)) continue;
    oldest = (
      entry: entry,
      years: isFullYear ? monthsAgo ~/ 12 : 0,
      months: isFullYear ? 0 : monthsAgo,
    );
  }
  return oldest;
}
