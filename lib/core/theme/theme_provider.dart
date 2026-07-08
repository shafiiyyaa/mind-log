import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_theme_data.dart';

/// Preferensi tema disimpan lokal (device). Bisa juga disinkronkan ke
/// kolom `theme_id` di tabel `profiles` pada Supabase kalau mau dibawa
/// lintas perangkat (lihat AuthService.updateThemePreference nanti).
class ThemeProvider extends ChangeNotifier {
  static const _prefKey = 'mindlog_theme_id';

  MindLogThemeId _themeId = MindLogThemeId.sakuraPastel; // default sesuai mockup
  MindLogThemeId get themeId => _themeId;
  MindLogTheme get theme => MindLogTheme.byId(_themeId);

  Future<void> loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefKey);
    if (saved != null) {
      _themeId = MindLogThemeId.values.firstWhere(
        (e) => e.name == saved,
        orElse: () => MindLogThemeId.sakuraPastel,
      );
      notifyListeners();
    }
  }

  Future<void> setTheme(MindLogThemeId id) async {
    _themeId = id;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, id.name);
  }
}

