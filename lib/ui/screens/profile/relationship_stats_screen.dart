import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/relationship_stats.dart';
import '../../../providers/app_state_provider.dart';
import '../../widgets/days_together_card.dart';
import '../../widgets/glass_card.dart';

/// "Us in numbers": a quiet look back, with nothing to win or lose.
class RelationshipStatsScreen extends StatelessWidget {
  const RelationshipStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );
    final stats = context.select<AppStateProvider, RelationshipStats>(
      (p) => p.relationshipStats,
    );
    final rows = [
      ('💬', 'statsAnswers', stats.sharedAnswers),
      ('📖', 'statsMemories', stats.memories),
      ('💌', 'statsNotes', stats.loveNotes),
      ('🕯️', 'statsDates', stats.dateIdeas),
      ('🏅', 'statsChallenges', stats.challenges),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          loc.t('statsTitle'),
          style: AppTextStyles.titleMedium(
            isDark: isDark,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          const DaysTogetherCard(),
          const SizedBox(height: 16),
          if (stats.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                loc.t('statsEmpty'),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium(isDark: isDark),
              ),
            ),
          for (final (icon, labelKey, count) in rows)
            RelationshipStatTile(
              key: ValueKey(labelKey),
              icon: icon,
              label: loc.t(labelKey),
              count: count,
              isDark: isDark,
            ),
        ],
      ),
    );
  }
}

class RelationshipStatTile extends StatelessWidget {
  final String icon;
  final String label;
  final int count;
  final bool isDark;

  const RelationshipStatTile({
    super.key,
    required this.icon,
    required this.label,
    required this.count,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: GlassCard(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            ExcludeSemantics(
              child: Text(icon, style: const TextStyle(fontSize: 24)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.labelLarge(isDark: isDark),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$count',
              style: AppTextStyles.displaySmall(
                isDark: isDark,
              ).copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
