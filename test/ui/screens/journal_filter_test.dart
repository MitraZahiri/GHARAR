import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/memories/memories_hub_screen.dart';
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
        child: const MaterialApp(home: MemoriesHubScreen()),
      ),
    );
    await tester.pump();
  }

  final search = find.byKey(const ValueKey('journal-search'));

  testWidgets('an empty journal has nothing to search', (tester) async {
    await pump(tester);
    expect(search, findsNothing);
  });

  testWidgets('typing narrows the list and clearing restores it', (
    tester,
  ) async {
    provider
      ..addJournalEntry(title: 'Paris trip', notes: '', moodEmoji: '✨')
      ..addJournalEntry(title: 'Quiet coffee', notes: '', moodEmoji: '☕');
    await pump(tester);

    await tester.enterText(search, 'coffee');
    await tester.pump();
    expect(find.text('Quiet coffee'), findsOneWidget);
    expect(find.text('Paris trip'), findsNothing);

    await tester.enterText(search, 'nothing like this');
    await tester.pump();
    expect(find.text('No memories match your search.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pump();
    expect(find.text('Paris trip'), findsOneWidget);
  });

  testWidgets('a mood chip filters and is dropped with its last memory', (
    tester,
  ) async {
    provider
      ..addJournalEntry(title: 'Paris trip', notes: '', moodEmoji: '✨')
      ..addJournalEntry(title: 'Quiet coffee', notes: '', moodEmoji: '☕');
    await pump(tester);

    await tester.tap(find.byKey(const ValueKey('journal-mood-☕')));
    await tester.pump();
    expect(find.text('Paris trip'), findsNothing);

    provider.deleteJournalEntry(provider.journalEntries.first.id);
    await tester.pump();
    expect(find.text('Paris trip'), findsOneWidget);
    expect(storage.getJournal(), hasLength(1));
  });
}
