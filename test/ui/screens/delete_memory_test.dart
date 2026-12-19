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

  setUp(() {
    provider
      ..addJournalEntry(title: 'Keep me', notes: '', moodEmoji: '💖')
      ..addJournalEntry(title: 'Remove me', notes: '', moodEmoji: '✨');
  });

  Finder deleteButtonOf(String title) => find.descendant(
    of: find.ancestor(
      of: find.text(title),
      matching: find.byType(JournalEntryCard),
    ),
    matching: find.byIcon(Icons.delete_outline_rounded),
  );

  testWidgets('a confirmed delete removes only that memory', (tester) async {
    await pump(tester);
    await tester.tap(deleteButtonOf('Remove me'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('confirm-delete')));
    await tester.pumpAndSettle();

    expect(find.text('Remove me'), findsNothing);
    expect(find.text('Keep me'), findsOneWidget);
    expect(storage.getJournal()?.map((e) => e.title), ['Keep me']);
  });

  testWidgets('cancelling keeps the memory', (tester) async {
    await pump(tester);
    await tester.tap(deleteButtonOf('Remove me'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(provider.journalEntries, hasLength(2));
  });

  test('deleting an unknown memory changes nothing', () {
    var notified = false;
    provider.addListener(() => notified = true);
    provider.deleteJournalEntry('missing');
    expect(notified, isFalse);
    expect(provider.journalEntries, hasLength(2));
  });
}
