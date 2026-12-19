import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/special_date_model.dart';
import '../../../providers/app_state_provider.dart';
import '../../widgets/confirm_delete_dialog.dart';
import '../../widgets/glass_card.dart';
import 'add_special_date_modal.dart';

class SpecialDatesScreen extends StatelessWidget {
  const SpecialDatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final isTr = context.select<AppStateProvider, bool>((p) => p.isTurkish);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );
    final now = context.select<AppStateProvider, DateTime>(
      (p) => DateUtils.dateOnly(p.now),
    );
    final dates = context.select<AppStateProvider, List<SpecialDateModel>>(
      (p) => p.specialDates,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isTr ? 'Özel Günlerimiz & Geri Sayım' : 'Special Dates & Countdowns',
          style: AppTextStyles.titleMedium(
            isDark: isDark,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: isTr ? 'Özel Gün Ekle' : 'Add Special Date',
            onPressed: () => _showAddDateModal(context),
          ),
        ],
      ),
      body:
          dates.isEmpty
              ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    loc.t('datesEmpty'),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium(isDark: isDark),
                  ),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  final item = dates[index];
                  return SpecialDateItemTile(
                    key: ValueKey(item.id),
                    item: item,
                    isDark: isDark,
                    isTr: isTr,
                    loc: loc,
                    now: now,
                    onDelete: () => _delete(context, item, loc, isTr),
                  );
                },
              ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    SpecialDateModel item,
    AppLocalizations loc,
    bool isTr,
  ) async {
    final provider = context.read<AppStateProvider>();
    final confirmed = await confirmDelete(
      context,
      loc: loc,
      itemName: item.title(isTr),
    );
    if (confirmed) provider.deleteSpecialDate(item.id);
  }

  void _showAddDateModal(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddSpecialDateModal(),
    );
  }
}

class SpecialDateItemTile extends StatelessWidget {
  final SpecialDateModel item;
  final bool isDark;
  final bool isTr;
  final AppLocalizations loc;
  final DateTime now;
  final VoidCallback? onDelete;

  const SpecialDateItemTile({
    super.key,
    required this.item,
    required this.isDark,
    required this.isTr,
    required this.loc,
    required this.now,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final days = item.daysUntilFrom(now);
    final isPast = days < 0;
    final isSoon = !isPast && days <= 14;

    return GlassCard(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color:
                  isDark
                      ? AppColors.darkCardElevated
                      : AppColors.blushPinkLight,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(item.icon, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.t(SpecialDateCategory.fromKey(item.category).labelKey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall(isDark: isDark).copyWith(
                    fontSize: 10,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? AppColors.blushPinkDeep
                            : AppColors.burgundyRose,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.title(isTr),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleMedium(
                    isDark: isDark,
                  ).copyWith(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  MaterialLocalizations.of(context).formatShortDate(item.date),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall(isDark: isDark),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Days Countdown Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient:
                  isSoon
                      ? AppColors.sunsetGold
                      : (isDark
                          ? AppColors.darkCardGradient
                          : AppColors.intimateCardGradient),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color:
                    isSoon
                        ? AppColors.streakFlame
                        : (isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isPast ? '✓' : '$days',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color:
                        isSoon
                            ? Colors.white
                            : (isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.deepBurgundy),
                  ),
                ),
                Text(
                  loc.t(isPast ? 'datePast' : 'daysUntil'),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color:
                        isSoon
                            ? Colors.white.withValues(alpha: 0.9)
                            : (isDark
                                ? AppColors.darkTextMuted
                                : AppColors.lightTextMuted),
                  ),
                ),
              ],
            ),
          ),
          if (onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              color:
                  isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
              tooltip: loc.t('deleteAction'),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}
