import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/profile/profile_settings_screen.dart';
import 'package:gharar/ui/screens/profile/relationship_stats_screen.dart';
import 'package:gharar/ui/widgets/days_together_card.dart';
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
        child: const MaterialApp(home: ProfileSettingsScreen()),
      ),
    );
    await tester.pump();
  }

  testWidgets('opens from the days together card and updates live', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.byType(DaysTogetherCard));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Us in numbers'), findsOneWidget);
    expect(find.textContaining('Your story starts here'), findsOneWidget);

    provider.addJournalEntry(title: 'Snow', notes: '', moodEmoji: '✨');
    await tester.pump();
    final memories = find.byKey(const ValueKey('statsMemories'));
    expect(
      find.descendant(of: memories, matching: find.text('1')),
      findsOneWidget,
    );
    expect(find.textContaining('Your story starts here'), findsNothing);
    expect(storage.getJournal(), hasLength(1));
  });

  testWidgets('fits a small phone in the longest translation', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    provider.setLanguageCode('fr');
    await tester.pumpWidget(
      ChangeNotifierProvider<AppStateProvider>.value(
        value: provider,
        child: const MaterialApp(home: RelationshipStatsScreen()),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
