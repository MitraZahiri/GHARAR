import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/models/relationship_stats.dart';
import 'package:gharar/providers/app_state_provider.dart';
import 'package:gharar/services/storage_service.dart';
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
    provider.linkPartner(partnerName: 'Elif', avatar: '🌸');
  });

  test('a new couple starts at zero', () {
    expect(provider.relationshipStats, const RelationshipStats());
    expect(provider.relationshipStats.isEmpty, isTrue);
  });

  test('counts what the couple did together', () {
    final first = provider.questions[0].id;
    final second = provider.questions[1].id;
    provider
      ..submitAnswer(questionId: first, answerText: 'Mine')
      ..simulatePartnerAnswer(first)
      // Only one partner answered this one, so it is not shared yet.
      ..submitAnswer(questionId: second, answerText: 'Mine')
      ..addJournalEntry(title: 'Snow', notes: '', moodEmoji: '✨')
      ..postLoveNote(text: 'Hi')
      ..postLoveNote(text: 'Hi again')
      ..toggleCompleteActivity(provider.activities.first.id)
      ..toggleCompleteChallenge(provider.challenges.first.id);

    expect(
      provider.relationshipStats,
      const RelationshipStats(
        sharedAnswers: 1,
        memories: 1,
        loveNotes: 2,
        dateIdeas: 1,
        challenges: 1,
      ),
    );
    expect(provider.relationshipStats.isEmpty, isFalse);
  });

  test('both partners see the same numbers', () {
    final id = provider.questions.first.id;
    provider
      ..submitAnswer(questionId: id, answerText: 'Mine')
      ..simulatePartnerAnswer(id)
      ..postLoveNote(text: 'Hi');
    final mine = provider.relationshipStats;
    provider.switchActivePartner();
    expect(provider.relationshipStats, mine);
  });
}
