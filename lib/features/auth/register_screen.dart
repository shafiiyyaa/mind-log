import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/common_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  Future<void> _register() async {
    if (_nameCtrl.text.trim().isEmpty || _emailCtrl.text.trim().isEmpty || _passCtrl.text.length < 8) {
      showMindLogSnackBar(context, 'Lengkapi data (password minimal 8 karakter)');
      return;
    }
    setState(() => _loading = true);
    try {
      await context.read<AuthService>().register(
            email: _emailCtrl.text.trim(),
            password: _passCtrl.text,
            displayName: _nameCtrl.text.trim(),
          );
      if (!mounted) return;
      showMindLogSnackBar(context, 'Akun berhasil dibuat! Silakan masuk.');
      context.go('/login');
    } catch (e) {
      if (!mounted) return;
      showMindLogSnackBar(context, 'Registrasi gagal: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;

    return MindLogScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(color: theme.surface, borderRadius: BorderRadius.circular(14)),
                  alignment: Alignment.center,
                  child: const Text('🌙', style: TextStyle(fontSize: 26)),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MindLog', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: theme.textPrimary)),
                    Text('EVERY PHASE MATTERS',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: theme.primary)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text('Buat akun baru 🌱', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.textPrimary)),
            const SizedBox(height: 4),
            Text('Mulai perjalanan refleksimu hari ini', style: TextStyle(color: theme.textSecondary)),
            const SizedBox(height: 24),

            Text('Nama panggilan', style: TextStyle(fontWeight: FontWeight.w600, color: theme.textPrimary)),
            const SizedBox(height: 6),
            TextField(controller: _nameCtrl, decoration: const InputDecoration(hintText: 'Panggil aku...')),
            const SizedBox(height: 16),

            Text('Email', style: TextStyle(fontWeight: FontWeight.w600, color: theme.textPrimary)),
            const SizedBox(height: 6),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(hintText: 'kamu@email.com'),
            ),
            const SizedBox(height: 16),

            Text('Password', style: TextStyle(fontWeight: FontWeight.w600, color: theme.textPrimary)),
            const SizedBox(height: 6),
            TextField(
              controller: _passCtrl,
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'Minimal 8 karakter',
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, size: 20),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _loading ? null : _register,
              child: _loading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Daftar Sekarang 🌟'),
            ),
            const SizedBox(height: 16),
            Center(
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: theme.textSecondary),
                  children: [
                    const TextSpan(text: 'Sudah punya akun? '),
                    TextSpan(
                      text: 'Masuk',
                      style: TextStyle(color: theme.primary, fontWeight: FontWeight.w700),
                      recognizer: TapGestureRecognizer()..onTap = () => context.go('/login'),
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