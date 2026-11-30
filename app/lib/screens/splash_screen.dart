import 'dart:async';

import 'package:flutter/material.dart';

import 'home_screen.dart';
import '../services/storage_service.dart';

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
  bool _lightTheme = false;

  @override
  void initState() {
    super.initState();
    StorageService().readLightTheme().then((value) {
      if (mounted) setState(() => _lightTheme = value);
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scale = Tween<double>(begin: .90, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    // Keep this as the only introductory page, then open the VPN home screen.
    _timer = Timer(const Duration(milliseconds: 3500), () {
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

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: _lightTheme ? const Color(0xFFF2F7FF) : const Color(0xFF091321),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _lightTheme
                  ? const [Color(0xFFF9FCFF), Color(0xFFEAF3FF), Color(0xFFDCEBFF)]
                  : const [Color(0xFF101A2B), Color(0xFF091321), Color(0xFF07101C)],
            ),
          ),
          child: SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  children: [
                    const Spacer(flex: 3),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x9938CFFF),
                            blurRadius: 34,
                            spreadRadius: 3,
                          ),
                          BoxShadow(
                            color: Color(0x88FFFF33),
                            blurRadius: 48,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/brand/nova_logo_new.jpg',
                        width: 220,
                        height: 220,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'NOVA VPN',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3.2,
                        color: Color(0xFF36B9FF),
                        shadows: [
                          Shadow(color: Color(0xAA168DFF), blurRadius: 14),
                          Shadow(color: Color(0x7736B9FF), blurRadius: 24),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'JEYRAN GROUP',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3.2,
                        color: Color(0xFFFF454F),
                        shadows: [
                          Shadow(color: Color(0xCCFF2638), blurRadius: 16),
                          Shadow(color: Color(0x99FF2638), blurRadius: 26),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '30071366',
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF36B9FF),
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2.2,
                      ),
                    ),
                    const Spacer(flex: 4),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
