import 'dart:math' as math;
import 'package:flutter/material.dart';

class NeonBackground extends StatefulWidget {
  final Widget child;

  const NeonBackground({
    super.key,
    required this.child,
  });

  @override
  State<NeonBackground> createState() => _NeonBackgroundState();
}

class _NeonBackgroundState extends State<NeonBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _glow({
    required double size,
    required Color color,
    required Alignment alignment,
  }) {
    return Align(
      alignment: alignment,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final value =
              (math.sin(_controller.value * math.pi * 2) + 1) / 2;

          return Transform.translate(
            offset: Offset(
              math.sin(_controller.value * math.pi * 2) * 35,
              math.cos(_controller.value * math.pi * 2) * 25,
            ),
            child: Container(
              width: size + (value * 20),
              height: size + (value * 20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.18 + (value * 0.10)),
                    blurRadius: 100,
                    spreadRadius: 25,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main dark background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF020617),
                Color(0xFF06152E),
                Color(0xFF071B38),
                Color(0xFF020617),
              ],
            ),
          ),
        ),

        // Blue animated neon glow
        _glow(
          size: 250,
          color: Colors.cyanAccent,
          alignment: const Alignment(-1.2, -0.9),
        ),

        // Purple animated neon glow
        _glow(
          size: 220,
          color: Colors.purpleAccent,
          alignment: const Alignment(1.2, -0.4),
        ),

        // Pink animated neon glow
        _glow(
          size: 180,
          color: Colors.pinkAccent,
          alignment: const Alignment(0.8, 1.1),
        ),

        // Green/blue glow
        _glow(
          size: 150,
          color: Colors.blueAccent,
          alignment: const Alignment(-1.0, 0.9),
        ),

        // Dark transparent overlay
        Container(
          color: Colors.black.withOpacity(0.12),
        ),

        // Actual page content
        widget.child,
      ],
    );
  }
}