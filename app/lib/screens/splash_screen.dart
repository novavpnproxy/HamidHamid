import 'dart:async';

import 'package:flutter/material.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  Timer? _timer;

  static const Color _background = Color(0xFF080B20);
  static const Color _cyan = Color(0xFF38CFFF);
  static const Color _red = Color(0xFFFF4655);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scale = Tween<double>(begin: .96, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();

    _timer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  TextStyle _glow({
    required double size,
    required Color color,
    required double spacing,
  }) {
    return TextStyle(
      color: color,
      fontSize: size,
      fontWeight: FontWeight.w900,
      letterSpacing: spacing,
      shadows: [
        Shadow(color: color.withValues(alpha: .8), blurRadius: 12),
        Shadow(color: color.withValues(alpha: .35), blurRadius: 26),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SizedBox.expand(
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final logoSize =
                      (constraints.maxWidth * .57).clamp(160.0, 240.0);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 3),
                      Image.asset(
                        'assets/brand/nova_logo_shield_transparent.png',
                        width: logoSize,
                        height: logoSize,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'NOVA VPN',
                        textAlign: TextAlign.center,
                        style: _glow(size: 27, color: _cyan, spacing: 4),
                      ),
                      const SizedBox(height: 13),
                      Text(
                        'JEYRAN GROUP',
                        textAlign: TextAlign.center,
                        style: _glow(size: 19, color: _red, spacing: 2.8),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'اینترنت آزاد را با ما تجربه کنید',
                        textAlign: TextAlign.center,
                        style: _glow(size: 14, color: _cyan, spacing: .2),
                      ),
                      const Spacer(flex: 3),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 22),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '300766',
                              textDirection: TextDirection.ltr,
                              style: _glow(size: 15, color: _red, spacing: 2.2),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              '4.6.6.0',
                              textDirection: TextDirection.ltr,
                              style: _glow(
                                size: 13,
                                color: _cyan,
                                spacing: 1.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
