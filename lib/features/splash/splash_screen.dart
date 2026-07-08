import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_theme_data.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final themeProvider = context.read<ThemeProvider>();
    final auth = context.read<AuthService>();

    await themeProvider.loadSavedTheme(); // fallback tema lokal dulu

    if (auth.isLoggedIn) {
      try {
        final profile = await auth.fetchProfile();
        final themeIdStr = profile?['theme_id'] as String?;
        if (themeIdStr != null) {
          final id = MindLogThemeId.values.firstWhere(
            (e) => e.name == themeIdStr,
            orElse: () => themeProvider.themeId,
          );
          await themeProvider.setTheme(id); // tema akun ini yang dipakai
        }
      } catch (_) {
        // gagal ambil profile, tetap lanjut pakai tema lokal
      }
    }

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    context.go(auth.isLoggedIn ? '/home' : '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return MindLogScaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 100),
            const SizedBox(height: 20),
            CircularProgressIndicator(color: theme.primary),
          ],
        ),
      ),
    );
  }
}