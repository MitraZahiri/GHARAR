import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DateTime now;
  late AppStateProvider provider;

  setUp(() async {
    now = DateTime(2026, 12, 14, 12);
    SharedPreferences.setMockInitialValues({});
    provider = AppStateProvider(
      StorageService(await SharedPreferences.getInstance()),
      clock: () => now,
    );
    provider.completeOnboarding(
      name: 'Kerem',
      avatar: '🕊️',
      relationshipStage: 'married',
      goals: const [],
      languageCode: 'en',
    );
    provider.linkPartner(partnerName: 'Elif', avatar: '🌸');
  });

  void reveal(int question) {
    final id = provider.questions[question].id;
    provider.submitAnswer(questionId: id, answerText: 'Mine');
    provider.simulatePartnerAnswer(id);
  }

  test('several reveals in one day count once', () {
    expect(provider.connectionStreak, 1);
    reveal(0);
    reveal(1);
    reveal(2);
    expect(provider.connectionStreak, 1);
  });

  test('a reveal on each new day grows the streak', () {
    for (var day = 1; day <= 3; day++) {
      now = now.add(const Duration(days: 1));
      reveal(day);
    }
    expect(provider.connectionStreak, 4);
  });

  test('editing an answer that was already revealed does not count', () {
    reveal(0);
    now = now.add(const Duration(days: 1));
    provider.submitAnswer(
      questionId: provider.questions.first.id,
      answerText: 'Edited',
    );
    expect(provider.connectionStreak, 1);
  });

  test('a missed day shows zero and the next reveal starts over', () {
    now = now.add(const Duration(days: 1));
    reveal(0);
    expect(provider.connectionStreak, 2);

    now = now.add(const Duration(days: 2));
    expect(provider.connectionStreak, 0);

    reveal(1);
    expect(provider.connectionStreak, 1);
  });
}
