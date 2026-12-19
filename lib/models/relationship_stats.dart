/// What a couple has done together so far, counted from their own data.
class RelationshipStats {
  /// Questions both partners answered.
  final int sharedAnswers;
  final int memories;
  final int loveNotes;
  final int dateIdeas;
  final int challenges;

  const RelationshipStats({
    this.sharedAnswers = 0,
    this.memories = 0,
    this.loveNotes = 0,
    this.dateIdeas = 0,
    this.challenges = 0,
  });

  bool get isEmpty => this == const RelationshipStats();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RelationshipStats &&
          sharedAnswers == other.sharedAnswers &&
          memories == other.memories &&
          loveNotes == other.loveNotes &&
          dateIdeas == other.dateIdeas &&
          challenges == other.challenges;

  @override
  int get hashCode =>
      Object.hash(sharedAnswers, memories, loveNotes, dateIdeas, challenges);
}
