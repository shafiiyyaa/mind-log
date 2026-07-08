import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/theme_provider.dart';
import '../history/history_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  Widget _buildScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const HistoryScreen();
      case 2:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;

    return Scaffold(
      // Dibangun ulang tiap ganti tab -> data selalu ditarik ulang dari Supabase,
      // jadi Riwayat & Profil selalu nampilin angka terbaru setelah Simpan Catatan.
      body: _buildScreen(_index),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: theme.surface,
        indicatorColor: theme.primary.withOpacity(0.18),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: theme.primary), label: 'Beranda'),
          NavigationDestination(icon: const Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month, color: theme.primary), label: 'Riwayat'),
          NavigationDestination(icon: const Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: theme.primary), label: 'Profil'),
        ],
      ),
    );
  }
}