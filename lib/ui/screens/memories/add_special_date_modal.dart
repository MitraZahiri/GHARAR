import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/special_date_model.dart';
import '../../../providers/app_state_provider.dart';
import '../../widgets/gradient_button.dart';

/// Bottom sheet for a new countdown: its name, its kind and its day.
class AddSpecialDateModal extends StatefulWidget {
  const AddSpecialDateModal({super.key});

  @override
  State<AddSpecialDateModal> createState() => _AddSpecialDateModalState();
}

class _AddSpecialDateModalState extends State<AddSpecialDateModal> {
  final _titleController = TextEditingController();
  SpecialDateCategory _category = SpecialDateCategory.anniversary;
  late DateTime _date;

  @override
  void initState() {
    super.initState();
    _date = context.read<AppStateProvider>().now.add(const Duration(days: 30));
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1950),
      lastDate: DateTime(_date.year + 50),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    context.read<AppStateProvider>().addSpecialDate(
      titleEn: title,
      titleTr: title,
      date: _date,
      category: _category.key,
      icon: _category.icon,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<AppStateProvider, bool>((p) => p.isDarkMode);
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );

    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 20,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              loc.t('dateAddTitle'),
              style: AppTextStyles.titleMedium(
                isDark: isDark,
              ).copyWith(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const ValueKey('special-date-title'),
              controller: _titleController,
              decoration: InputDecoration(labelText: loc.t('dateNameLabel')),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: [
                for (final category in SpecialDateCategory.values)
                  ChoiceChip(
                    key: ValueKey('special-date-${category.name}'),
                    label: Text('${category.icon} ${loc.t(category.labelKey)}'),
                    selected: category == _category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              loc.t(_category.repeatsYearly ? 'dateRepeats' : 'dateOnce'),
              style: AppTextStyles.bodySmall(isDark: isDark),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.calendar_month_rounded, size: 18),
                label: Text(
                  MaterialLocalizations.of(context).formatShortDate(_date),
                ),
                onPressed: _pickDate,
              ),
            ),
            const SizedBox(height: 20),
            GradientButton(
              key: const ValueKey('special-date-save'),
              text: loc.t('dateStartCountdown'),
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
