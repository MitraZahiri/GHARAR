import '../core/utils/connection_streak.dart';

/// Kinds of special dates; [key] is the stored value.
enum SpecialDateCategory {
  anniversary('Anniversary', '💍', 'dateAnniversary', repeatsYearly: true),
  birthday('Birthday', '🎂', 'dateBirthday', repeatsYearly: true),
  trip('Trip', '✈️', 'dateTrip', repeatsYearly: false),
  dateNight('Date Night', '🍷', 'dateNight', repeatsYearly: false),
  milestone('Milestone', '🏆', 'dateMilestone', repeatsYearly: true);

  const SpecialDateCategory(
    this.key,
    this.icon,
    this.labelKey, {
    required this.repeatsYearly,
  });

  final String key;
  final String icon;
  final String labelKey;
  final bool repeatsYearly;

  static SpecialDateCategory fromKey(String key) =>
      values.where((c) => c.key == key).firstOrNull ?? anniversary;
}

class SpecialDateModel {
  final String id;
  final String titleEn;
  final String titleTr;
  final DateTime date;
  final String
  category; // 'Anniversary', 'Birthday', 'Trip', 'Date Night', 'Milestone'
  final String icon;
  final String notes;
  final bool reminderEnabled;

  const SpecialDateModel({
    required this.id,
    required this.titleEn,
    required this.titleTr,
    required this.date,
    required this.category,
    required this.icon,
    this.notes = '',
    this.reminderEnabled = true,
  });

  String title(bool isTr) => isTr ? titleTr : titleEn;

  int get daysUntil => daysUntilFrom(DateTime.now());

  /// Days from [now] to the next time this date comes around. Negative for
  /// a one-time event that is over.
  int daysUntilFrom(DateTime now) {
    if (!SpecialDateCategory.fromKey(category).repeatsYearly) {
      return calendarDaysBetween(now, date);
    }
    final thisYear = calendarDaysBetween(
      now,
      DateTime(now.year, date.month, date.day),
    );
    if (thisYear >= 0) return thisYear;
    return calendarDaysBetween(
      now,
      DateTime(now.year + 1, date.month, date.day),
    );
  }

  /// Soonest first; events that are over go last, the latest of them first.
  static List<SpecialDateModel> sortedByUpcoming(
    Iterable<SpecialDateModel> dates,
    DateTime now,
  ) => [...dates]..sort((a, b) {
    final aDays = a.daysUntilFrom(now);
    final bDays = b.daysUntilFrom(now);
    if (aDays < 0 && bDays < 0) return bDays.compareTo(aDays);
    if (aDays < 0 || bDays < 0) return aDays < 0 ? 1 : -1;
    return aDays.compareTo(bDays);
  });

  SpecialDateModel copyWith({
    String? id,
    String? titleEn,
    String? titleTr,
    DateTime? date,
    String? category,
    String? icon,
    String? notes,
    bool? reminderEnabled,
  }) {
    return SpecialDateModel(
      id: id ?? this.id,
      titleEn: titleEn ?? this.titleEn,
      titleTr: titleTr ?? this.titleTr,
      date: date ?? this.date,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      notes: notes ?? this.notes,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'titleEn': titleEn,
    'titleTr': titleTr,
    'date': date.toIso8601String(),
    'category': category,
    'icon': icon,
    'notes': notes,
    'reminderEnabled': reminderEnabled,
  };

  factory SpecialDateModel.fromJson(Map<String, dynamic> json) {
    return SpecialDateModel(
      id: json['id'] as String,
      titleEn: json['titleEn'] as String,
      titleTr: json['titleTr'] as String,
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      category: json['category'] as String? ?? 'Anniversary',
      icon: json['icon'] as String? ?? '🎉',
      notes: json['notes'] as String? ?? '',
      reminderEnabled: json['reminderEnabled'] as bool? ?? true,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpecialDateModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          titleEn == other.titleEn &&
          titleTr == other.titleTr &&
          date == other.date &&
          category == other.category &&
          icon == other.icon &&
          notes == other.notes &&
          reminderEnabled == other.reminderEnabled;

  @override
  int get hashCode =>
      id.hashCode ^
      titleEn.hashCode ^
      titleTr.hashCode ^
      date.hashCode ^
      category.hashCode ^
      icon.hashCode ^
      notes.hashCode ^
      reminderEnabled.hashCode;
}
