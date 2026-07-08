import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import 'floating_emoji_background.dart';

/// Scaffold utama MindLog. Karena fokus proyek ini adalah WEB, konten
/// dibatasi max-width dan diletakkan di tengah pada layar lebar (desktop),
/// sementara di layar sempit (mobile browser) konten melebar penuh —
/// jadi tetap satu basis kode yang sama-sama nyaman di web & mobile.
class MindLogScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final bool showFloatingEmojis;
  final double maxContentWidth;

  const MindLogScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.showFloatingEmojis = true,
    this.maxContentWidth = 480,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 720;

    return Scaffold(
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.background, theme.headerGradientEnd.withOpacity(0.35)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            if (showFloatingEmojis) Positioned.fill(child: FloatingEmojiBackground(emojis: theme.floatingEmojis)),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? maxContentWidth : double.infinity),
                  child: isWide
                      ? Container(
                          margin: const EdgeInsets.symmetric(vertical: 24),
                          decoration: BoxDecoration(
                            color: theme.background,
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: [
                              BoxShadow(color: theme.textPrimary.withOpacity(0.12), blurRadius: 40, offset: const Offset(0, 20)),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: body,
                        )
                      : body,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MindLogHeaderCard extends StatelessWidget {
  final Widget child;
  const MindLogHeaderCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.headerGradientStart, theme.headerGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: child,
    );
  }
}

class MindLogCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const MindLogCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Material(
      color: theme.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [BoxShadow(color: theme.textPrimary.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: child,
        ),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  final String? emoji;
  final Widget? trailing;
  const SectionLabel(this.text, {super.key, this.emoji, this.trailing});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          emoji != null ? '$emoji  $text' : text,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: theme.primary),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class JournalTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const JournalTextField({
    super.key,
    required this.controller,
    this.hintText = 'Tulis apa yang kamu rasakan hari ini...',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>().theme;
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: theme.textSecondary.withOpacity(0.15))),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        maxLines: 8,
        minLines: 5,
        style: TextStyle(fontSize: 15, height: 2.0, color: theme.textPrimary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: theme.textSecondary),
          filled: false,
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

void showMindLogSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}