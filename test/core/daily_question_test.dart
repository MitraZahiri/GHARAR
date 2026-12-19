import 'package:flutter_test/flutter_test.dart';
import 'package:gharar/core/utils/daily_question.dart';

void main() {
  test('is the same all day and changes at midnight', () {
    final morning = questionIndexForDay(DateTime(2026, 12, 19, 0, 1), 24);
    final night = questionIndexForDay(DateTime(2026, 12, 19, 23, 59), 24);
    final tomorrow = questionIndexForDay(DateTime(2026, 12, 20, 0, 1), 24);

    expect(night, morning);
    expect(tomorrow, (morning + 1) % 24);
  });

  test('goes through every question before repeating one', () {
    final seen = {
      for (var day = 0; day < 24; day++)
        questionIndexForDay(DateTime(2026, 12, 19 + day), 24),
    };
    expect(seen, hasLength(24));
  });

  test('stays in range for any date and for an empty list', () {
    expect(
      questionIndexForDay(DateTime(1960, 1, 1), 24),
      inInclusiveRange(0, 23),
    );
    expect(questionIndexForDay(DateTime(2026), 0), 0);
  });
}
