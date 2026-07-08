import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/daily_entry.dart';
import 'supabase_service.dart';

class MoodService {
  final SupabaseClient _client = SupabaseService.client;
  String get _uid => _client.auth.currentUser!.id;

  Future<void> upsertEntry({
    required DateTime date,
    required String mood,
    required int stressLevel,
    required String journalText,
  }) async {
    final entry = DailyEntry(
      userId: _uid,
      date: DateTime(date.year, date.month, date.day),
      mood: mood,
      stressLevel: stressLevel,
      journalText: journalText,
    );
    await _client.from('daily_entries').upsert(entry.toInsertJson(), onConflict: 'user_id,entry_date');
  }

  Future<DailyEntry?> getEntryForDate(DateTime date) async {
    final d = '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final data = await _client.from('daily_entries').select().eq('user_id', _uid).eq('entry_date', d).maybeSingle();
    return data == null ? null : DailyEntry.fromJson(data);
  }

  Future<List<DailyEntry>> getAllEntries() async {
    final data = await _client.from('daily_entries').select().eq('user_id', _uid).order('entry_date', ascending: false);
    return (data as List).map((e) => DailyEntry.fromJson(e)).toList();
  }

  Future<void> deleteEntry(String id) async {
    await _client.from('daily_entries').delete().eq('id', id);
  }

  Future<MoodStats> getStats() async {
    final entries = await getAllEntries();
  if (entries.isEmpty) return const MoodStats(totalEntries: 0, streakDays: 0, avgStress: 0);

  final avg = entries.map((e) => e.stressLevel).reduce((a, b) => a + b) / entries.length;

  final uniqueDates = entries.map((e) => DateTime(e.date.year, e.date.month, e.date.day)).toSet().toList()
    ..sort((a, b) => b.compareTo(a));

  int streak = 0;
  DateTime expected = DateTime.now();
  expected = DateTime(expected.year, expected.month, expected.day);

  for (final d in uniqueDates) {
    if (d == expected) {
      streak++;
      expected = expected.subtract(const Duration(days: 1));
    } else if (d.isBefore(expected)) {
      break; // ada hari yang bolong, streak berhenti di sini
    }
  }

  return MoodStats(totalEntries: entries.length, streakDays: streak, avgStress: avg);
}
 }


class MoodStats {
  final int totalEntries;
  final int streakDays;
  final double avgStress;
  const MoodStats({required this.totalEntries, required this.streakDays, required this.avgStress});
}