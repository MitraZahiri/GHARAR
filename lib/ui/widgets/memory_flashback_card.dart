import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/on_this_day.dart';
import '../../providers/app_state_provider.dart';
import 'glass_card.dart';

/// "On this day": a memory written exactly some years or months ago.
/// Takes no space on days without one.
class MemoryFlashbackCard extends StatelessWidget {
  const MemoryFlashbackCard({super.key});

  String _age(AppLocalizations loc, MemoryFlashback flashback) {
    final isYears = flashback.years > 0;
    final count = isYears ? flashback.years : flashback.months;
    final unit = isYears ? 'flashbackYear' : 'flashbackMonth';
    return count == 1
        ? loc.t('${unit}One')
        : loc.format('${unit}s', {'n': '$count'});
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );
    final flashback = context.select<AppStateProvider, MemoryFlashback?>(
      (p) => p.memoryFlashback,
    );
    if (flashback == null) return const SizedBox.shrink();
    final entry = flashback.entry;

    return GlassCard(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      gradient:
          isDark ? AppColors.darkCardGradient : AppColors.intimateCardGradient,
      borderColor: AppColors.champagneGold,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(entry.moodEmoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${loc.t('flashbackTitle')} • ${_age(loc, flashback)}',
                  style: AppTextStyles.bodySmall(isDark: isDark).copyWith(
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? AppColors.blushPinkDeep
                            : AppColors.burgundyRose,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  entry.title,
                  style: AppTextStyles.titleMedium(isDark: isDark),
                ),
                if (entry.notes.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    entry.notes,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMedium(isDark: isDark),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
