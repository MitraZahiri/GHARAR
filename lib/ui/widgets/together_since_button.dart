import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/app_state_provider.dart';

/// The day the couple got together; tapping it lets them correct the date.
class TogetherSinceButton extends StatelessWidget {
  const TogetherSinceButton({super.key});

  Future<void> _pickDate(BuildContext context, DateTime current) async {
    final provider = context.read<AppStateProvider>();
    final today = DateUtils.dateOnly(provider.now);
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isAfter(today) ? today : current,
      firstDate: DateTime(1950),
      lastDate: today,
    );
    if (picked != null) provider.setAnniversaryDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );
    final since = context.select<AppStateProvider, DateTime?>(
      (p) => p.couple?.anniversaryDate,
    );
    if (since == null) return const SizedBox.shrink();

    final date = MaterialLocalizations.of(context).formatShortDate(since);
    return Tooltip(
      message: loc.t('togetherSinceEdit'),
      child: TextButton.icon(
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
        icon: const Icon(Icons.edit_calendar_rounded, size: 16),
        label: Text(
          loc.format('togetherSince', {'date': date}),
          style: AppTextStyles.bodySmall(isDark: isDark),
        ),
        onPressed: () => _pickDate(context, since),
      ),
    );
  }
}
