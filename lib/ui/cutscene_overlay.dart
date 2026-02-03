import 'dart:async';
import 'package:flutter/material.dart';

class CutsceneOverlay extends StatefulWidget {
  final String title;
  final String subtitle;
  final VoidCallback onFinish;

  const CutsceneOverlay({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onFinish,
  });

  @override
  State<CutsceneOverlay> createState() => _CutsceneOverlayState();
}

class _CutsceneOverlayState extends State<CutsceneOverlay> {
  double _opacity = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Fade in
    Future.microtask(() => setState(() => _opacity = 1.0));

    // Auto-finish après 3.5s (tu peux changer)
    _timer = Timer(const Duration(milliseconds: 3500), () {
      widget.onFinish();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _skip() {
    _timer?.cancel();
    widget.onFinish();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _skip,
      child: Container(
        color: Colors.black.withOpacity(0.85),
        child: Center(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 600),
            opacity: _opacity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF00FFFF),
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  widget.subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontFamily: 'monospace',
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'TAP POUR PASSER',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                    fontFamily: 'monospace',
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}