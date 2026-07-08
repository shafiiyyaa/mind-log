import 'dart:math';
import 'package:flutter/material.dart';

/// Emoji dekoratif yang melayang perlahan naik dari bawah ke atas layar,
/// looping otomatis. Dipasang sebagai layer paling belakang di Stack.
class FloatingEmojiBackground extends StatefulWidget {
  final List<String> emojis;
  final int itemCount;

  const FloatingEmojiBackground({super.key, required this.emojis, this.itemCount = 12});

  @override
  State<FloatingEmojiBackground> createState() => _FloatingEmojiBackgroundState();
}

class _Particle {
  late double startX, size, speed, delay, drift, opacity;
  late String emoji;
}

class _FloatingEmojiBackgroundState extends State<FloatingEmojiBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<_Particle> _particles = [];
  final Random _rand = Random();

  @override
  void initState() {
    super.initState();
    _generate();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 22))..repeat();
  }

  @override
  void didUpdateWidget(covariant FloatingEmojiBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.emojis != widget.emojis) _generate();
  }

  void _generate() {
    _particles.clear();
    for (int i = 0; i < widget.itemCount; i++) {
      _particles.add(_Particle()
        ..startX = _rand.nextDouble()
        ..size = 14 + _rand.nextDouble() * 18
        ..speed = 14 + _rand.nextDouble() * 16
        ..delay = _rand.nextDouble()
        ..drift = (_rand.nextDouble() - 0.5) * 50
        ..opacity = 0.18 + _rand.nextDouble() * 0.28
        ..emoji = widget.emojis[_rand.nextInt(widget.emojis.length)]);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Stack(
                children: _particles.map((p) {
                  final t = (_controller.value + p.delay) % 1.0;
                  final y = h * (1 - t);
                  final x = (p.startX * w) + sin(t * 2 * pi) * p.drift;
                  final fadeIn = (t < 0.1) ? t / 0.1 : 1.0;
                  final fadeOut = (t > 0.85) ? (1 - t) / 0.15 : 1.0;
                  final opacity = (p.opacity * fadeIn * fadeOut).clamp(0.0, 1.0);
                  return Positioned(
                    left: x.clamp(0, w - p.size),
                    top: y,
                    child: Opacity(opacity: opacity, child: Text(p.emoji, style: TextStyle(fontSize: p.size))),
                  );
                }).toList(),
              );
            },
          );
        },
      ),
    );
  }
}