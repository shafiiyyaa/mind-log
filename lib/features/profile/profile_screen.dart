import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/mood_service.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _moodService = MoodService();
  Map<String, dynamic>? _profile;
  MoodStats? _stats;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profile = await context.read<AuthService>().fetchProfile();
    final stats = await _moodService.getStats();
    if (mounted) {
      setState(() {
        _profile = profile;
        _stats = stats;
        _loading = false;
      });
    }
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu bisa masuk lagi kapan saja.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Ya, Keluar')),
        ],
      ),
    );
    if (confirm == true) {
      await context.read<AuthService>().logout();
      if (mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    final displayName = _profile?['display_name'] ?? 'Pengguna MindLog';
    final email = context.watch<AuthService>().currentUser?.email ?? '-';

    if (_loading) {
      return MindLogScaffold(body: Center(child: CircularProgressIndicator(color: theme.primary)));
    }

    return MindLogScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MindLogHeaderCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                        alignment: Alignment.center,
                        child: Text(
                          displayName.toString().isNotEmpty ? displayName.toString()[0].toUpperCase() : 'A',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: theme.primary),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(displayName.toString(), style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            Text(email, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(child: _StatCard(emoji: '📝', value: '${_stats?.totalEntries ?? 0}', label: 'Catatan')),
                      const SizedBox(width: 10),
                      Expanded(child: _StatCard(emoji: '🔥', value: '${_stats?.streakDays ?? 0}', label: 'Hari berturut')),
                      const SizedBox(width: 10),
                      Expanded(child: _StatCard(emoji: '📊', value: (_stats?.avgStress ?? 0).toStringAsFixed(1), label: 'Rata-rata stres')),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MindLogCard(
                    onTap: () => context.push('/theme-picker'),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(color: theme.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                          alignment: Alignment.center,
                          child: Text(theme.emoji, style: const TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Tema aktif', style: TextStyle(color: theme.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                              Text(theme.label, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        OutlinedButton(onPressed: () => context.push('/theme-picker'), child: const Text('Ganti Tema')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  MindLogCard(
                    child: _MenuRow(icon: Icons.notifications_outlined, title: 'Pengingat harian', subtitle: 'Setiap hari pukul 20:00'),
                  ),
                  const SizedBox(height: 12),
                  MindLogCard(
                    child: _MenuRow(icon: Icons.lock_outline, title: 'Privasi & keamanan', subtitle: 'PIN & kunci app'),
                  ),
                  const SizedBox(height: 12),
                  MindLogCard(
                    child: _MenuRow(icon: Icons.file_upload_outlined, title: 'Ekspor catatan', subtitle: 'Unduh sebagai PDF'),
                  ),
                  const SizedBox(height: 12),
                  MindLogCard(
                    child: _MenuRow(icon: Icons.chat_bubble_outline, title: 'Beri masukan', subtitle: 'Bantu kami berkembang'),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _logout,
                      style: OutlinedButton.styleFrom(foregroundColor: Colors.redAccent, side: const BorderSide(color: Colors.redAccent)),
                      icon: const Icon(Icons.logout),
                      label: const Text('Keluar'),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji, value, label;
  const _StatCard({required this.emoji, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const _MenuRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: theme.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          alignment: Alignment.center,
          child: Icon(icon, color: theme.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: theme.textPrimary)),
              Text(subtitle, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            ],
          ),
        ),
        Icon(Icons.chevron_right, color: theme.textSecondary),
      ],
    );
  }
}