import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/mood_data.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/mood_service.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';
import '../music/music_player.dart';
import 'widgets/mood_card.dart';
import 'widgets/stress_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _moodService = MoodService();
  final _journalCtrl = TextEditingController();

  String? _selectedMood;
  int _stressLevel = 3;
  bool _loading = true;
  bool _saving = false;
  String? _displayName;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final profile = await context.read<AuthService>().fetchProfile();
    try {
      final entry = await _moodService.getEntryForDate(DateTime.now());
      if (entry != null) {
        _selectedMood = entry.mood;
        _stressLevel = entry.stressLevel;
        _journalCtrl.text = entry.journalText;
      }
    } catch (_) {
      // belum ada entry hari ini, biarkan kosong
    }
    if (mounted) {
      setState(() {
        _displayName = profile?['display_name'] ?? 'Kamu';
        _loading = false;
      });
    }
  }

  Future<void> _save() async {
    if (_selectedMood == null) {
      showMindLogSnackBar(context, 'Pilih mood-mu hari ini dulu ya 🙂');
      return;
    }
    setState(() => _saving = true);
    try {
      await _moodService.upsertEntry(
        date: DateTime.now(),
        mood: _selectedMood!,
        stressLevel: _stressLevel,
        journalText: _journalCtrl.text.trim(),
      );
      if (!mounted) return;
      showMindLogSnackBar(context, 'Catatan hari ini tersimpan ✨');
    } catch (e) {
      if (!mounted) return;
      showMindLogSnackBar(context, 'Gagal menyimpan: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _journalCtrl.dispose();
    super.dispose();
  }

  String _formatToday() {
    const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', "Jum'at", 'Sabtu', 'Minggu'];
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    final now = DateTime.now();
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;

    if (_loading) {
      return MindLogScaffold(body: Center(child: CircularProgressIndicator(color: theme.primary)));
    }

    return MindLogScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header gradient card (sesuai mockup)
            MindLogHeaderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_formatToday(), style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(
                    'Halo, $_displayName! 👋',
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  const Text('How are you feeling today?', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -20),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Kartu Suasana Hati
                    MindLogCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionLabel('Suasana Hati', emoji: '🌈'),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 88,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: kMoodOptions.length,
                              separatorBuilder: (_, i ) => const SizedBox(width: 10),
                              itemBuilder: (_, i) {
                                final mood = kMoodOptions[i];
                                return MoodCard(
                                  mood: mood,
                                  selected: _selectedMood == mood.id,
                                  onTap: () => setState(() => _selectedMood = mood.id),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Kartu Tingkat Stres
                    MindLogCard(
                      child: StressSlider(value: _stressLevel, onChanged: (v) => setState(() => _stressLevel = v)),
                    ),
                    const SizedBox(height: 14),

                    // Kartu Journal
                    MindLogCard(
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SectionLabel(
                                'Catatan Hari Ini',
                                emoji: '📔',
                                trailing: Text(
                                  '${_journalCtrl.text.length} karakter',
                                  style: TextStyle(color: theme.textSecondary, fontSize: 12),
                                ),
                              ),
                              const SizedBox(height: 10),
                              JournalTextField(
                                controller: _journalCtrl,
                                onChanged: (_) => setState(() {}),
                              ),
                            ],
                          ),
                          // Tombol musik mengambang di pojok kanan bawah kartu
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: () => MusicPlayerBar.open(context),
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: theme.primary,
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(color: theme.primary.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
                                ),
                                child: const Icon(Icons.music_note, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    ElevatedButton.icon(
                      onPressed: _saving ? null : _save,
                      icon: _saving
                          ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text('💙', style: TextStyle(fontSize: 16)),
                      label: Text(_saving ? 'Menyimpan...' : 'Simpan Catatan Hari Ini'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}