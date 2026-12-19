import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/relationship_milestone.dart';
import '../../providers/app_state_provider.dart';
import 'glass_card.dart';

/// How many days the couple has been together and what they celebrate next.
class DaysTogetherCard extends StatelessWidget {
  final VoidCallback? onTap;

  const DaysTogetherCard({super.key, this.onTap});

  String _milestoneText(AppLocalizations loc, RelationshipMilestone next) {
    final name = loc.format(next.isYears ? 'milestoneYears' : 'milestoneDays', {
      'n': '${next.count}',
    });
    return next.isToday
        ? loc.format('milestoneToday', {'milestone': name})
        : loc.format('milestoneNext', {
          'milestone': name,
          'days': '${next.daysLeft}',
        });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );
    final days = context.select<AppStateProvider, int?>((p) => p.daysTogether);
    final next = context.select<AppStateProvider, RelationshipMilestone?>(
      (p) => p.upcomingMilestone,
    );
    if (days == null || next == null) return const SizedBox.shrink();

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          Text(
            next.isToday ? '🎉' : '💞',
            style: const TextStyle(fontSize: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      '$days',
                      style: AppTextStyles.displaySmall(
                        isDark: isDark,
                      ).copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      loc.t('daysTogetherLabel'),
                      style: AppTextStyles.labelLarge(isDark: isDark),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _milestoneText(loc, next),
                  style: AppTextStyles.bodySmall(isDark: isDark).copyWith(
                    color:
                        isDark
                            ? AppColors.blushPinkDeep
                            : AppColors.burgundyRose,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: AppColors.lightTextMuted,
            ),
        ],
      ),
    );
  }
}
