import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class MusicTrack {
  final String title;
  final String category;
  final String url; // path relatif di assets/music/
  const MusicTrack({required this.title, required this.category, required this.url});
}

/// GANTI daftar ini sesuai file musik yang kamu taruh di assets/music/.
/// Nama di 'url:' harus PERSIS sama dengan nama file fisiknya
/// (huruf besar/kecil & ekstensi ikut diperhatikan).
const List<MusicTrack> kMusicTracks = [
  MusicTrack(title: 'Soft Rain Lo-fi', category: 'Lo-fi', url: 'music/lofi_soft_rain.mp3'),
  MusicTrack(title: 'Gentle Piano', category: 'Piano', url: 'music/piano_gentle.mp3'),
  MusicTrack(title: 'Ambient Calm', category: 'Ambient', url: 'music/ambient_calm.mp3'),
  MusicTrack(title: 'Evening Relax', category: 'Relaxing', url: 'music/relaxing_evening.mp3'),
];

class MusicService extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();
  MusicTrack? _current;
  bool _isPlaying = false;

  MusicTrack? get current => _current;
  bool get isPlaying => _isPlaying;

  MusicService() {
    _player.onPlayerStateChanged.listen((state) {
      _isPlaying = state == PlayerState.playing;
      notifyListeners();
    });
  }

  Future<void> play(MusicTrack track) async {
    _current = track;
    await _player.stop();
    await _player.play(AssetSource(track.url));
    await _player.setReleaseMode(ReleaseMode.loop);
    notifyListeners();
  }

  Future<void> togglePlayPause() async {
    if (_current == null) return;
    _isPlaying ? await _player.pause() : await _player.resume();
  }

  Future<void> stop() async {
    await _player.stop();
    _current = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}