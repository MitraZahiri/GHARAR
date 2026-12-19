import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/widgets/together_since_button.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final now = DateTime(2026, 12, 19, 12);
  late AppStateProvider provider;
  late StorageService storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storage = StorageService(await SharedPreferences.getInstance());
    provider = AppStateProvider(storage, clock: () => now);
  });

  void onboard() => provider.completeOnboarding(
    name: 'Kerem',
    avatar: '🕊️',
    relationshipStage: 'married',
    goals: const [],
    languageCode: 'en',
  );

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    ChangeNotifierProvider<AppStateProvider>.value(
      value: provider,
      child: const MaterialApp(home: Scaffold(body: TogetherSinceButton())),
    ),
  );

  test('the start date is saved, without its time of day', () {
    onboard();
    expect(provider.setAnniversaryDate(DateTime(2024, 5, 2, 17)), isTrue);
    expect(provider.couple?.anniversaryDate, DateTime(2024, 5, 2));
    expect(storage.getCouple()?.anniversaryDate, DateTime(2024, 5, 2));
  });

  test('a future start date is rejected', () {
    onboard();
    final before = provider.couple?.anniversaryDate;
    expect(provider.setAnniversaryDate(DateTime(2026, 12, 20)), isFalse);
    expect(provider.couple?.anniversaryDate, before);
  });

  testWidgets('picking a day updates the label', (tester) async {
    onboard();
    await pump(tester);
    expect(find.textContaining('Dec 19'), findsOneWidget);

    await tester.tap(find.byType(TogetherSinceButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(provider.couple?.anniversaryDate, DateTime(2026, 12, 3));
    expect(find.textContaining('Dec 3'), findsOneWidget);
  });

  testWidgets('shows nothing before there is a couple', (tester) async {
    await pump(tester);
    expect(find.byType(TextButton), findsNothing);
  });
}
