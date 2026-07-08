import 'package:flutter/material.dart';

class MoodOption {
  final String id;
  final String label;
  final String emoji;
  final Color circleColor;
  final Color badgeColor;

  const MoodOption({
    required this.id,
    required this.label,
    required this.emoji,
    required this.circleColor,
    required this.badgeColor,
  });
}

const List<MoodOption> kMoodOptions = [
  MoodOption(id: 'happy', label: 'Happy', emoji: '😊', circleColor: Color(0xFFFFE8B0), badgeColor: Color(0xFF6FCF97)),
  MoodOption(id: 'calm', label: 'Calm', emoji: '😌', circleColor: Color(0xFFCDEFDD), badgeColor: Color(0xFF6FCF97)),
  MoodOption(id: 'excited', label: 'Excited', emoji: '🤩', circleColor: Color(0xFFF3D9F7), badgeColor: Color(0xFFF2B84B)),
  MoodOption(id: 'sad', label: 'Sad', emoji: '😢', circleColor: Color(0xFFFFDDB0), badgeColor: Color(0xFFF2B84B)),
  MoodOption(id: 'angry', label: 'Angry', emoji: '😠', circleColor: Color(0xFFFFD3B0), badgeColor: Color(0xFFF2726C)),
  MoodOption(id: 'tired', label: 'Tired', emoji: '🥱', circleColor: Color(0xFFFFD8A8), badgeColor: Color(0xFFF2B84B)),
  MoodOption(id: 'stressed', label: 'Stressed', emoji: '😖', circleColor: Color(0xFFFFCFAE), badgeColor: Color(0xFFF2726C)),
];

MoodOption moodById(String id) =>
    kMoodOptions.firstWhere((m) => m.id == id, orElse: () => kMoodOptions.first);

Color stressBadgeColor(int level) {
  if (level <= 3) return const Color(0xFF6FCF97);
  if (level <= 6) return const Color(0xFFF2B84B);
  return const Color(0xFFF2726C);
}