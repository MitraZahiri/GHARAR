import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/app_state_provider.dart';

/// Heart that adds a question to, or removes it from, the favorites.
class FavoriteQuestionButton extends StatelessWidget {
  final String questionId;

  const FavoriteQuestionButton({super.key, required this.questionId});

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<AppStateProvider, bool>(
      (p) => p.isFavoriteQuestion(questionId),
    );
    final loc = AppLocalizations(
      context.select<AppStateProvider, Locale>((p) => p.locale),
    );

    return IconButton(
      isSelected: isFavorite,
      icon: const Icon(Icons.favorite_border_rounded, size: 20),
      selectedIcon: const Icon(
        Icons.favorite_rounded,
        size: 20,
        color: AppColors.burgundyRose,
      ),
      tooltip: loc.t(isFavorite ? 'favoriteRemove' : 'favoriteAdd'),
      onPressed:
          () => context.read<AppStateProvider>().toggleFavoriteQuestion(
            questionId,
          ),
    );
  }
}
