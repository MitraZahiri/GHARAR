import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/daily_questions/question_vault_screen.dart';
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

  testWidgets('lists the questions without errors on a small phone', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byType(QuestionVaultItemCard), findsWidgets);

    tester.view.physicalSize = const Size(320, 568);
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('an answer marks its question as pending, then revealed', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Pending'), findsNothing);

    final id = provider.questions.first.id;
    provider.submitAnswer(questionId: id, answerText: 'Mine');
    await tester.pump();
    expect(find.text('Pending'), findsOneWidget);

    provider.simulatePartnerAnswer(id);
    await tester.pump();
    expect(find.text('Revealed ✨'), findsOneWidget);
    expect(storage.getAnswers()[id], hasLength(2));
  });
}
