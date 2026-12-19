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
    provider.addJournalEntry(
      title: 'First snow',
      notes: 'Cold hands, warm tea',
      moodEmoji: '☕',
    );
  });

  testWidgets('a memory comes back one year later', (tester) async {
    now = DateTime(2027, 12, 19, 8);
    await pump(tester);
    expect(find.text('On this day • 1 year ago'), findsOneWidget);
    expect(find.text('First snow'), findsNWidgets(2));
  });

  testWidgets('and six months later, in the chosen language', (tester) async {
    provider.setLanguageCode('de');
    now = DateTime(2027, 6, 19, 8);
    await pump(tester);
    expect(find.text('An diesem Tag • vor 6 Monaten'), findsOneWidget);
  });

  testWidgets('ordinary days show no flashback', (tester) async {
    now = DateTime(2027, 12, 20, 8);
    await pump(tester);
    expect(find.textContaining('On this day'), findsNothing);
    expect(find.text('First snow'), findsOneWidget);
    expect(storage.getJournal()?.single.date, DateTime(2026, 12, 19, 12));
  });
}
