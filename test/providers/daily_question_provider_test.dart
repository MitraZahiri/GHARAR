import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DateTime now;

  Future<AppStateProvider> openApp() async => AppStateProvider(
    StorageService(await SharedPreferences.getInstance()),
    clock: () => now,
  );

  setUp(() {
    now = DateTime(2026, 12, 19, 9);
    SharedPreferences.setMockInitialValues({});
  });

  test('two phones show the same question on the same day', () async {
    final mine = await openApp();
    now = DateTime(2026, 12, 19, 22);
    final theirs = await openApp();
    expect(mine.currentQuestion?.id, theirs.currentQuestion?.id);
  });

  test('a new day brings a new question without restarting', () async {
    final provider = await openApp();
    final today = provider.currentQuestion?.id;
    now = now.add(const Duration(days: 1));
    expect(provider.currentQuestion?.id, isNot(today));
  });

  test('a question drawn by hand lasts until midnight', () async {
    final provider = await openApp();
    final daily = provider.currentQuestionIndex;
    provider.nextQuestion();
    final picked = (daily + 1) % provider.questions.length;
    expect(provider.currentQuestionIndex, picked);

    provider.setQuestionIndex((daily + 5) % provider.questions.length);
    now = now.add(const Duration(days: 1));
    expect(provider.currentQuestionIndex, picked);
  });

  test('drawing another question never repeats the visible one', () async {
    final provider = await openApp();
    for (var i = 0; i < 30; i++) {
      final before = provider.currentQuestionIndex;
      provider.drawRandomQuestion();
      expect(provider.currentQuestionIndex, isNot(before));
    }
  });
}
