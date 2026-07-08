import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/mood_data.dart';
import '../../../core/theme/theme_provider.dart';

class MoodCard extends StatelessWidget {
  final MoodOption mood;
  final bool selected;
  final VoidCallback onTap;

  const MoodCard({super.key, required this.mood, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: theme.background,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? theme.primary : Colors.transparent, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: mood.circleColor,
                shape: BoxShape.circle,
                boxShadow: selected
                    ? [BoxShadow(color: theme.primary.withOpacity(0.35), blurRadius: 8, offset: const Offset(0, 3))]
                    : [],
              ),
              alignment: Alignment.center,
              child: Text(mood.emoji, style: const TextStyle(fontSize: 20)),
            ),
            const SizedBox(height: 4),
            Text(
              mood.label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? theme.primary : theme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}