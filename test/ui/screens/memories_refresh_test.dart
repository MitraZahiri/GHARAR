import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/memories/memories_hub_screen.dart';
import 'package:gharar/ui/screens/memories/special_dates_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppStateProvider provider;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    provider = AppStateProvider(
      StorageService(await SharedPreferences.getInstance()),
    );
    provider.completeOnboarding(
      name: 'Kerem',
      avatar: '🕊️',
      relationshipStage: 'married',
      goals: const [],
      languageCode: 'en',
    );
  });

  Future<void> pump(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ChangeNotifierProvider<AppStateProvider>.value(
        value: provider,
        child: MaterialApp(home: screen),
      ),
    );
    await tester.pump();
  }

  testWidgets('a new memory appears in the open journal', (tester) async {
    await pump(tester, const MemoriesHubScreen());
    provider.addJournalEntry(title: 'First memory', notes: '', moodEmoji: '💖');
    await tester.pump();
    expect(find.text('First memory'), findsOneWidget);

    provider.addJournalEntry(title: 'Second memory', notes: '', moodEmoji: '✨');
    await tester.pump();
    expect(find.text('Second memory'), findsOneWidget);
  });

  testWidgets('a new special date appears in the open list', (tester) async {
    await pump(tester, const SpecialDatesScreen());
    provider.addSpecialDate(
      titleEn: 'Paris',
      titleTr: 'Paris',
      date: DateTime.now().add(const Duration(days: 3)),
      category: 'Trip',
      icon: '🗼',
    );
    await tester.pump();
    expect(find.text('Paris'), findsOneWidget);
  });

  test('lists already handed out are never changed afterwards', () async {
    final journal = provider.journalEntries;
    final notes = provider.loveNotes;
    final messages = provider.aiMessages;
    final messageCount = messages.length;

    provider.addJournalEntry(title: 'New', notes: '', moodEmoji: '💖');
    provider.postLoveNote(text: 'Hi');
    final reply = provider.sendAIMessage('Hello');

    expect(journal, isEmpty);
    expect(notes, isEmpty);
    expect(messages, hasLength(messageCount));
    await reply;
    expect(provider.aiMessages, hasLength(messageCount + 2));
  });
}
