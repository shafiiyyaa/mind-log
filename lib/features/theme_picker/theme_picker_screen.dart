import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_theme_data.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';

class ThemePickerScreen extends StatelessWidget {
  const ThemePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ThemeProvider>();
    final activeTheme = provider.theme;

    return MindLogScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back, color: activeTheme.textPrimary)),
              ],
            ),
            Text('Pilih Tema 🎨', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: activeTheme.textPrimary)),
            const SizedBox(height: 4),
            Text('Tema aktif: ${activeTheme.label} ${activeTheme.emoji}', style: TextStyle(color: activeTheme.textSecondary)),
            const SizedBox(height: 20),
            for (final category in ThemeCategory.values) ...[
              Text(
                '${category.emoji} ${category.label}',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: activeTheme.primary),
              ),
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.05,
                children: MindLogTheme.byCategory(category).map((t) {
                  final isSelected = t.id == provider.themeId;
                  return GestureDetector(
                    onTap: () {
                      provider.setTheme(t.id);
                      final auth = context.read<AuthService>();
                      if (auth.isLoggedIn) auth.updateThemePreference(t.id);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [t.headerGradientStart, t.background],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? t.primary : Colors.transparent, width: 3),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Stack(
                        children: [
                          if (isSelected)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
                                child: const Icon(Icons.check, color: Colors.white, size: 14),
                              ),
                            ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(t.emoji, style: const TextStyle(fontSize: 32)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: t.swatchDots
                                    .map((c) => Container(
                                          width: 8,
                                          height: 8,
                                          margin: const EdgeInsets.symmetric(horizontal: 2),
                                          decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: Colors.white38)),
                                        ))
                                    .toList(),
                              ),
                              const SizedBox(height: 8),
                              Text(t.label, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: t.textPrimary, fontSize: 13)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}