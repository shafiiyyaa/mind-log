import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Kategori dipakai HANYA untuk mengelompokkan tema di halaman "Pilih Tema"
/// (sesuai mockup), bukan untuk membatasi siapa boleh pakai tema apa —
/// semua pengguna bebas pilih tema dari kategori manapun.
enum ThemeCategory { feminine, masculine, neutral }

extension ThemeCategoryLabel on ThemeCategory {
  String get label => switch (this) {
        ThemeCategory.feminine => 'Feminin',
        ThemeCategory.masculine => 'Maskulin',
        ThemeCategory.neutral => 'Netral',
      };
  String get emoji => switch (this) {
        ThemeCategory.feminine => '🌸',
        ThemeCategory.masculine => '🌙',
        ThemeCategory.neutral => '✨',
      };
}

enum MindLogThemeId {
  sakuraPastel, peachBloom, lavenderDream, roseGold, cottonCandy, // feminin
  midnight, forestSlate, espresso, steelBlue, autumnRust, // maskulin
  vintageJournal, nature, cloud, // netral
}

class MindLogTheme {
  final MindLogThemeId id;
  final ThemeCategory category;
  final String label;
  final String emoji;
  final Color background;
  final Color headerGradientStart;
  final Color headerGradientEnd;
  final Color surface;
  final Color primary;
  final Color secondary;
  final Color textPrimary;
  final Color textSecondary;
  final List<Color> swatchDots;
  final List<String> floatingEmojis;

  const MindLogTheme({
    required this.id,
    required this.category,
    required this.label,
    required this.emoji,
    required this.background,
    required this.headerGradientStart,
    required this.headerGradientEnd,
    required this.surface,
    required this.primary,
    required this.secondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.swatchDots,
    required this.floatingEmojis,
  });

  ThemeData toThemeData() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.light(
        primary: primary,
        secondary: secondary,
        surface: surface,
        onPrimary: Colors.white,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.quicksandTextTheme().apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          elevation: 0,
          textStyle: GoogleFonts.quicksand(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: BorderSide(color: primary, width: 1.6),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: primary.withOpacity(0.15),
        thumbColor: primary,
        overlayColor: primary.withOpacity(0.15),
        trackHeight: 6,
      ),
    );
  }

  static const List<MindLogTheme> all = [
    // ---------------- FEMININ ----------------
    MindLogTheme(
      id: MindLogThemeId.sakuraPastel,
      category: ThemeCategory.feminine,
      label: 'Sakura Pastel',
      emoji: '🌸',
      background: Color(0xFFFFF0F5),
      headerGradientStart: Color(0xFFF8AFC8),
      headerGradientEnd: Color(0xFFF6C6D9),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFFEC1E7D),
      secondary: Color(0xFFF6A8C6),
      textPrimary: Color(0xFF4A3550),
      textSecondary: Color(0xFF9C8299),
      swatchDots: [Color(0xFFEC1E7D), Color(0xFFF6C6D9), Color(0xFFFFFFFF)],
      floatingEmojis: ['🌸', '🌷', '💗', '🦋', '✨'],
    ),
    MindLogTheme(
      id: MindLogThemeId.peachBloom,
      category: ThemeCategory.feminine,
      label: 'Peach Bloom',
      emoji: '🍑',
      background: Color(0xFFFFF3EA),
      headerGradientStart: Color(0xFFFFB98A),
      headerGradientEnd: Color(0xFFFFD9B0),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFFF07A3D),
      secondary: Color(0xFFFFC59A),
      textPrimary: Color(0xFF5A4034),
      textSecondary: Color(0xFFA8877A),
      swatchDots: [Color(0xFFF07A3D), Color(0xFFFFD9B0), Color(0xFFFFFFFF)],
      floatingEmojis: ['🍑', '🌼', '🦋', '✨', '🌻'],
    ),
    MindLogTheme(
      id: MindLogThemeId.lavenderDream,
      category: ThemeCategory.feminine,
      label: 'Lavender Dream',
      emoji: '💜',
      background: Color(0xFFF5F1FC),
      headerGradientStart: Color(0xFFB79AE8),
      headerGradientEnd: Color(0xFFD6C4F2),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFF8B5FD1),
      secondary: Color(0xFFC9B3EC),
      textPrimary: Color(0xFF443A57),
      textSecondary: Color(0xFF9689AC),
      swatchDots: [Color(0xFF8B5FD1), Color(0xFFD6C4F2), Color(0xFFFFFFFF)],
      floatingEmojis: ['💜', '🔮', '🦄', '✨', '🌙'],
    ),
    MindLogTheme(
      id: MindLogThemeId.roseGold,
      category: ThemeCategory.feminine,
      label: 'Rose Gold',
      emoji: '✨',
      background: Color(0xFFFBF1EC),
      headerGradientStart: Color(0xFFE0A899),
      headerGradientEnd: Color(0xFFF0D2C4),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFFC97A65),
      secondary: Color(0xFFE7BBA8),
      textPrimary: Color(0xFF54382F),
      textSecondary: Color(0xFFA1897E),
      swatchDots: [Color(0xFFC97A65), Color(0xFFE7BBA8), Color(0xFFFFFFFF)],
      floatingEmojis: ['✨', '🌹', '💍', '💫', '🤍'],
    ),
    MindLogTheme(
      id: MindLogThemeId.cottonCandy,
      category: ThemeCategory.feminine,
      label: 'Cotton Candy',
      emoji: '🍬',
      background: Color(0xFFF4FAFE),
      headerGradientStart: Color(0xFFF7A8C4),
      headerGradientEnd: Color(0xFFA8D8F0),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFFE85AA0),
      secondary: Color(0xFF8FCBEE),
      textPrimary: Color(0xFF453C4D),
      textSecondary: Color(0xFF9791A3),
      swatchDots: [Color(0xFFE85AA0), Color(0xFF8FCBEE), Color(0xFFFFFFFF)],
      floatingEmojis: ['🍬', '🍭', '🎈', '☁️', '💕'],
    ),

    // ---------------- MASKULIN ----------------
    MindLogTheme(
      id: MindLogThemeId.midnight,
      category: ThemeCategory.masculine,
      label: 'Midnight',
      emoji: '🌙',
      background: Color(0xFF1B1E2E),
      headerGradientStart: Color(0xFF262B45),
      headerGradientEnd: Color(0xFF1B1E2E),
      surface: Color(0xFF262A3D),
      primary: Color(0xFF8B93F5),
      secondary: Color(0xFF5C63A8),
      textPrimary: Color(0xFFEDEBFB),
      textSecondary: Color(0xFFA8A6C9),
      swatchDots: [Color(0xFF8B93F5), Color(0xFF5C63A8), Color(0xFF1B1E2E)],
      floatingEmojis: ['🌙', '⭐', '✨', '🌌', '🪐'],
    ),
    MindLogTheme(
      id: MindLogThemeId.forestSlate,
      category: ThemeCategory.masculine,
      label: 'Forest Slate',
      emoji: '🌲',
      background: Color(0xFF16211C),
      headerGradientStart: Color(0xFF223229),
      headerGradientEnd: Color(0xFF16211C),
      surface: Color(0xFF1E2B24),
      primary: Color(0xFF5FAE7C),
      secondary: Color(0xFF3B5C48),
      textPrimary: Color(0xFFE6EFE9),
      textSecondary: Color(0xFF9FB6A8),
      swatchDots: [Color(0xFF5FAE7C), Color(0xFF3B5C48), Color(0xFF16211C)],
      floatingEmojis: ['🌲', '🍃', '🦉', '🌰', '🌌'],
    ),
    MindLogTheme(
      id: MindLogThemeId.espresso,
      category: ThemeCategory.masculine,
      label: 'Espresso',
      emoji: '🎩',
      background: Color(0xFF231712),
      headerGradientStart: Color(0xFF32211A),
      headerGradientEnd: Color(0xFF231712),
      surface: Color(0xFF2C1E18),
      primary: Color(0xFFD9A15C),
      secondary: Color(0xFF7A5240),
      textPrimary: Color(0xFFF0E4DA),
      textSecondary: Color(0xFFBBA192),
      swatchDots: [Color(0xFFD9A15C), Color(0xFF7A5240), Color(0xFF231712)],
      floatingEmojis: ['☕', '🎩', '📖', '🥃', '✨'],
    ),
    MindLogTheme(
      id: MindLogThemeId.steelBlue,
      category: ThemeCategory.masculine,
      label: 'Steel Blue',
      emoji: '🌊',
      background: Color(0xFF141C26),
      headerGradientStart: Color(0xFF1D2C3D),
      headerGradientEnd: Color(0xFF141C26),
      surface: Color(0xFF1C2836),
      primary: Color(0xFF5AA9E6),
      secondary: Color(0xFF35597A),
      textPrimary: Color(0xFFE7EFF6),
      textSecondary: Color(0xFF9FB2C4),
      swatchDots: [Color(0xFF5AA9E6), Color(0xFF35597A), Color(0xFF141C26)],
      floatingEmojis: ['🌊', '⚓', '🐋', '✨', '🌫️'],
    ),
    MindLogTheme(
      id: MindLogThemeId.autumnRust,
      category: ThemeCategory.masculine,
      label: 'Autumn Rust',
      emoji: '🍂',
      background: Color(0xFF241712),
      headerGradientStart: Color(0xFF3A241A),
      headerGradientEnd: Color(0xFF241712),
      surface: Color(0xFF2E1D16),
      primary: Color(0xFFD9713F),
      secondary: Color(0xFF8C4A2E),
      textPrimary: Color(0xFFF2E3D8),
      textSecondary: Color(0xFFC0A08E),
      swatchDots: [Color(0xFFD9713F), Color(0xFF8C4A2E), Color(0xFF241712)],
      floatingEmojis: ['🍂', '🍁', '🌰', '🦔', '☕'],
    ),

    // ---------------- NETRAL ----------------
    MindLogTheme(
      id: MindLogThemeId.vintageJournal,
      category: ThemeCategory.neutral,
      label: 'Vintage Journal',
      emoji: '📜',
      background: Color(0xFFF3E9D7),
      headerGradientStart: Color(0xFFD9A441),
      headerGradientEnd: Color(0xFFEBDCC0),
      surface: Color(0xFFFFFDF8),
      primary: Color(0xFFA97C50),
      secondary: Color(0xFFD9A441),
      textPrimary: Color(0xFF5B4636),
      textSecondary: Color(0xFF8A7361),
      swatchDots: [Color(0xFFA97C50), Color(0xFFD9A441), Color(0xFFF3E9D7)],
      floatingEmojis: ['📖', '🍂', '✒️', '☕', '🌾'],
    ),
    MindLogTheme(
      id: MindLogThemeId.nature,
      category: ThemeCategory.neutral,
      label: 'Nature',
      emoji: '🌿',
      background: Color(0xFFF1F5E9),
      headerGradientStart: Color(0xFF8FBD8E),
      headerGradientEnd: Color(0xFFE1EAD3),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFF6E9271),
      secondary: Color(0xFFA9C89C),
      textPrimary: Color(0xFF3E4F3A),
      textSecondary: Color(0xFF758C6E),
      swatchDots: [Color(0xFF6E9271), Color(0xFFA9C89C), Color(0xFFF1F5E9)],
      floatingEmojis: ['🌿', '🍃', '🌻', '🦋', '🌼'],
    ),
    MindLogTheme(
      id: MindLogThemeId.cloud,
      category: ThemeCategory.neutral,
      label: 'Cloud',
      emoji: '☁️',
      background: Color(0xFFF3F9FD),
      headerGradientStart: Color(0xFF8FC1E8),
      headerGradientEnd: Color(0xFFDCEEF9),
      surface: Color(0xFFFFFFFF),
      primary: Color(0xFF5A9BD6),
      secondary: Color(0xFFA9D0EC),
      textPrimary: Color(0xFF3B4D5C),
      textSecondary: Color(0xFF7C93A3),
      swatchDots: [Color(0xFF5A9BD6), Color(0xFFA9D0EC), Color(0xFFF3F9FD)],
      floatingEmojis: ['☁️', '🌤️', '💧', '🕊️', '✨'],
    ),
  ];

  static MindLogTheme byId(MindLogThemeId id) =>
      all.firstWhere((t) => t.id == id, orElse: () => all.first);

  static List<MindLogTheme> byCategory(ThemeCategory category) =>
      all.where((t) => t.category == category).toList();
}