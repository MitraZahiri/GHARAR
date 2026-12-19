import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:gharar/ui/widgets/days_together_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppStateProvider provider;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    provider = AppStateProvider(
      StorageService(await SharedPreferences.getInstance()),
      clock: () => DateTime(2026, 12, 19, 12),
    );
    provider.completeOnboarding(
      name: 'Kerem',
      avatar: '🕊️',
      relationshipStage: 'married',
      goals: const [],
      languageCode: 'en',
    );
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    ChangeNotifierProvider<AppStateProvider>.value(
      value: provider,
      child: const MaterialApp(home: Scaffold(body: DaysTogetherCard())),
    ),
  );

  testWidgets('counts the days and names the next milestone', (tester) async {
    provider.setAnniversaryDate(DateTime(2026, 1, 1));
    await pump(tester);
    expect(find.text('352'), findsOneWidget);
    expect(find.textContaining('Year 1'), findsOneWidget);
    expect(find.textContaining('13'), findsOneWidget);
  });

  testWidgets('celebrates a milestone on its day', (tester) async {
    provider.setAnniversaryDate(DateTime(2025, 12, 19));
    await pump(tester);
    expect(find.textContaining('Today'), findsOneWidget);
  });

  testWidgets('follows a corrected date and the language', (tester) async {
    await pump(tester);
    expect(find.text('0'), findsOneWidget);
    provider
      ..setLanguageCode('tr')
      ..setAnniversaryDate(DateTime(2026, 12, 9));
    await tester.pump();
    expect(find.text('10'), findsOneWidget);
    expect(find.text('gündür birlikte'), findsOneWidget);
  });
}
