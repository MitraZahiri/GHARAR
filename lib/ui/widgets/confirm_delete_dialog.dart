import 'package:flutter/material.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';

/// Asks before something is deleted for both partners. True when confirmed.
Future<bool> confirmDelete(
  BuildContext context, {
  required AppLocalizations loc,
  required String itemName,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder:
        (ctx) => AlertDialog(
          title: Text(loc.t('deleteTitle')),
          content: Text(loc.format('deleteConfirm', {'item': itemName})),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(loc.t('cancel')),
            ),
            ElevatedButton(
              key: const ValueKey('confirm-delete'),
              onPressed: () => Navigator.of(ctx).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.burgundyRose,
                foregroundColor: Colors.white,
              ),
              child: Text(loc.t('deleteAction')),
            ),
          ],
        ),
  );
  return confirmed ?? false;
}
