import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/services/seed_data_service.dart';

void main() {
  test('a new couple has not completed anything yet', () {
    expect(
      SeedDataService.defaultActivities.where((a) => a.isCompleted),
      isEmpty,
    );
    expect(
      SeedDataService.defaultChallenges.where((c) => c.isCompleted),
      isEmpty,
    );
  });
}
