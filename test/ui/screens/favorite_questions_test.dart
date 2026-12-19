import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/daily_questions/question_vault_screen.dart';
import 'package:gharar/ui/widgets/favorite_question_button.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DateTime now;
  late StorageService storage;
  late AppStateProvider provider;

  setUp(() async {
    now = DateTime(2026, 12, 19, 12);
    SharedPreferences.setMockInitialValues({});
    storage = StorageService(await SharedPreferences.getInstance());
    provider = AppStateProvider(storage, clock: () => now);
    provider.completeOnboarding(
      name: 'Kerem',
      avatar: '🕊️',
      relationshipStage: 'married',
      goals: const [],
      languageCode: 'en',
    );
    provider.linkPartner(partnerName: 'Elif', avatar: '🌸');
  });

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ChangeNotifierProvider<AppStateProvider>.value(
        value: provider,
        child: const MaterialApp(home: QuestionVaultScreen()),
      ),
    );
    await tester.pump();
  }

  final favoritesChip = find.byKey(const ValueKey('vault-favorites'));

  test('favorites survive a restart and can be removed', () {
    final id = provider.questions.first.id;
    provider.toggleFavoriteQuestion(id);
    expect(
      AppStateProvider(storage, clock: () => now).isFavoriteQuestion(id),
      isTrue,
    );

    provider.toggleFavoriteQuestion(id);
    expect(provider.isFavoriteQuestion(id), isFalse);
    expect(storage.getFavoriteQuestions(), isEmpty);
  });

  testWidgets('the heart adds a question to the favorites filter', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(favoritesChip);
    await tester.pump();
    expect(find.textContaining('No favorites yet'), findsOneWidget);

    await tester.tap(favoritesChip);
    await tester.pump();
    await tester.tap(find.byType(FavoriteQuestionButton).at(1));
    await tester.tap(favoritesChip);
    await tester.pump();

    final cards = find.byType(QuestionVaultItemCard);
    expect(cards, findsOneWidget);
    expect(
      tester.widget<QuestionVaultItemCard>(cards).question,
      provider.questions[1],
    );
  });
}
