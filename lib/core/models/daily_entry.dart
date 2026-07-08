class DailyEntry {
  final String? id;
  final String userId;
  final DateTime date;
  final String mood;
  final int stressLevel;
  final String journalText;
  final DateTime createdAt;
  final DateTime updatedAt;

  DailyEntry({
    this.id,
    required this.userId,
    required this.date,
    required this.mood,
    required this.stressLevel,
    required this.journalText,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  factory DailyEntry.fromJson(Map<String, dynamic> json) {
    return DailyEntry(
      id: json['id'] as String?,
      userId: json['user_id'] as String,
      date: DateTime.parse(json['entry_date'] as String),
      mood: json['mood'] as String,
      stressLevel: (json['stress_level'] as num).toInt(),
      journalText: json['journal_text'] as String? ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toInsertJson() {
    return {
      'user_id': userId,
      'entry_date':
          '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
      'mood': mood,
      'stress_level': stressLevel,
      'journal_text': journalText,
    };
  }
}