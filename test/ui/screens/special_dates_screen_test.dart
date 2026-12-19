import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/models/special_date_model.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/screens/memories/special_dates_screen.dart';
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
        child: const MaterialApp(home: SpecialDatesScreen()),
      ),
    );
    await tester.pump();
  }

  testWidgets('adds a trip with its own icon, and it happens once', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.byIcon(Icons.add_circle_outline_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Comes back every year'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('special-date-title')),
      'Lisbon',
    );
    await tester.tap(find.byKey(const ValueKey('special-date-trip')));
    await tester.pump();
    expect(find.text('Happens once'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('special-date-save')));
    await tester.pumpAndSettle();

    expect(find.text('Lisbon'), findsOneWidget);
    final saved = storage.getSpecialDates()?.firstWhere(
      (d) => d.titleEn == 'Lisbon',
    );
    expect(saved?.category, 'Trip');
    expect(saved?.icon, SpecialDateCategory.trip.icon);
  });

  testWidgets('a trip that is over reads as past, not as a countdown', (
    tester,
  ) async {
    provider.addSpecialDate(
      titleEn: 'Old trip',
      titleTr: 'Eski seyahat',
      date: now.subtract(const Duration(days: 3)),
      category: SpecialDateCategory.trip.key,
      icon: SpecialDateCategory.trip.icon,
    );
    await pump(tester);

    expect(find.text('past'), findsOneWidget);
    expect(find.text('-3'), findsNothing);
    expect(provider.specialDates.last.titleEn, 'Old trip');
  });

  testWidgets('deleting every date leaves a hint and stays deleted', (
    tester,
  ) async {
    await pump(tester);
    while (provider.specialDates.isNotEmpty) {
      await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('confirm-delete')));
      await tester.pumpAndSettle();
    }

    expect(find.textContaining('No special dates yet'), findsOneWidget);
    // The starter examples must not return on the next launch.
    final reopened = AppStateProvider(storage, clock: () => now);
    expect(reopened.specialDates, isEmpty);
  });
}
