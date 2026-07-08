import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/mood_data.dart';
import '../../../core/models/daily_entry.dart';
import '../../../core/theme/theme_provider.dart';

Future<void> showEntryDetailSheet(BuildContext context, DailyEntry entry) {
  final theme = context.read<ThemeProvider>().theme;
  final mood = moodById(entry.mood);

  return showModalBottomSheet(
    context: context,
    backgroundColor: theme.surface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: mood.circleColor, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(mood.emoji, style: const TextStyle(fontSize: 26)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mood.label, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.textPrimary)),
                      Text('${entry.date.day}/${entry.date.month}/${entry.date.year}', style: TextStyle(color: theme.textSecondary)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: stressBadgeColor(entry.stressLevel).withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Stres ${entry.stressLevel}',
                    style: TextStyle(color: stressBadgeColor(entry.stressLevel), fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              entry.journalText.isEmpty ? 'Tidak ada catatan jurnal untuk hari ini.' : entry.journalText,
              style: TextStyle(color: theme.textPrimary, fontSize: 15, height: 1.6),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      );
    },
  );
}