import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/music_service.dart';
import '../../core/theme/theme_provider.dart';

class MusicPlayerBar extends StatelessWidget {
  const MusicPlayerBar({super.key});

  static void open(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const MusicPlayerBar(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    final music = context.watch<MusicService>();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('🎵 Musik Latar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.textPrimary)),
              const Spacer(),
              if (music.current != null)
                IconButton(
                  onPressed: music.togglePlayPause,
                  icon: Icon(music.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill, color: theme.primary, size: 32),
                ),
            ],
          ),
          if (music.current != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12, top: 4),
              child: Text('Sedang memutar: ${music.current!.title}', style: TextStyle(color: theme.textSecondary)),
            ),
          const SizedBox(height: 8),
          ...kMusicTracks.map((track) {
            final isActive = music.current?.url == track.url;
            return Card(
              color: isActive ? theme.primary.withOpacity(0.12) : theme.background,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: ListTile(
                leading: Icon(Icons.music_note, color: isActive ? theme.primary : theme.textSecondary),
                title: Text(track.title, style: TextStyle(color: theme.textPrimary)),
                subtitle: Text(track.category, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                trailing: isActive && music.isPlaying ? Icon(Icons.equalizer, color: theme.primary) : null,
                onTap: () => music.play(track),
              ),
            );
          }),
          if (music.current != null)
            TextButton.icon(onPressed: music.stop, icon: const Icon(Icons.stop_circle_outlined), label: const Text('Hentikan Musik')),
        ],
      ),
    );
  }
}