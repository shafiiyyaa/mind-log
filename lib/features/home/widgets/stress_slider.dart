import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';

class StressSlider extends StatelessWidget {
  final int value; // 0-10
  final ValueChanged<int> onChanged;

  const StressSlider({super.key, required this.value, required this.onChanged});

  String _emojiFor(int v) {
    if (v <= 2) return '🥱';
    if (v <= 4) return '🙂';
    if (v <= 6) return '😐';
    if (v <= 8) return '😟';
    return '🔥';
  }

  String _labelFor(int v) {
    if (v <= 2) return 'Sangat rileks';
    if (v <= 4) return 'Tenang';
    if (v <= 6) return 'Lumayan menekan';
    if (v <= 8) return 'Cukup stres';
    return 'Sangat stres';
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${_emojiFor(value)}  Tingkat Stres',
              style: TextStyle(fontWeight: FontWeight.w700, color: theme.textPrimary),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: theme.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
              child: Text('$value/10', style: TextStyle(color: theme.primary, fontWeight: FontWeight.w700, fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(_labelFor(value), style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w600)),
        Slider(
          value: value.toDouble(),
          min: 0,
          max: 10,
          divisions: 10,
          onChanged: (v) => onChanged(v.round()),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('🌱 Rileks', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            Text('🔥 Stres', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
          ],
        ),
      ],
    );
  }
}