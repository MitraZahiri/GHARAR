import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';

/// Search field and mood chips above the couple journal.
class JournalFilterBar extends StatelessWidget {
  final TextEditingController controller;
  final List<String> moods;
  final String? selectedMood;
  final AppLocalizations loc;
  final VoidCallback onQueryChanged;
  final ValueChanged<String?> onMoodChanged;

  const JournalFilterBar({
    super.key,
    required this.controller,
    required this.moods,
    required this.selectedMood,
    required this.loc,
    required this.onQueryChanged,
    required this.onMoodChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const ValueKey('journal-search'),
            controller: controller,
            onChanged: (_) => onQueryChanged(),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: loc.t('journalSearchHint'),
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              suffixIcon:
                  controller.text.isEmpty
                      ? null
                      : IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        tooltip: loc.t('journalSearchClear'),
                        onPressed: () {
                          controller.clear();
                          onQueryChanged();
                        },
                      ),
            ),
          ),
          // One mood alone would filter nothing.
          if (moods.length > 1) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final mood in moods)
                  ChoiceChip(
                    key: ValueKey('journal-mood-$mood'),
                    label: Text(mood),
                    selected: mood == selectedMood,
                    onSelected:
                        (selected) => onMoodChanged(selected ? mood : null),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
