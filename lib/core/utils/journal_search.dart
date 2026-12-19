import '../../models/journal_entry_model.dart';

const _plainLetters = {
  'ı': 'i', 'ş': 's', 'ğ': 'g', 'ç': 'c', 'ß': 'ss', 'ñ': 'n', //
  'á': 'a', 'à': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a',
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
  'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i',
  'ó': 'o', 'ò': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o',
  'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u',
};

// Includes the dot that toLowerCase leaves behind for the Turkish İ.
final _combiningMarks = RegExp('[\u0300-\u036f]');

/// [text] without case or accents, so "ask" finds "Aşk".
String foldForSearch(String text) {
  final lower = text.toLowerCase().replaceAll(_combiningMarks, '');
  return lower.split('').map((c) => _plainLetters[c] ?? c).join();
}

/// Memories whose title, notes or tags contain [query] and, when given,
/// that carry [moodEmoji]. The order is kept.
List<JournalEntryModel> searchJournal(
  List<JournalEntryModel> entries, {
  String query = '',
  String? moodEmoji,
}) {
  final needle = foldForSearch(query.trim());
  return entries.where((entry) {
    if (moodEmoji != null && entry.moodEmoji != moodEmoji) return false;
    if (needle.isEmpty) return true;
    return [
      entry.title,
      entry.notes,
      ...entry.tags,
    ].any((text) => foldForSearch(text).contains(needle));
  }).toList();
}
