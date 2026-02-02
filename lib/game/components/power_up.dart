import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import '../rtype_game.dart';

class PowerUp extends PositionComponent with HasGameReference<RTypeGame> {
  double animPhase = 0;
  static const double speed = 80;

  PowerUp({required Vector2 position})
      : super(
          position: position,
          size: Vector2(30, 30),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    animPhase += 0.1;
    final pulse = 0.8 + 0.2 * sin(animPhase);
    
    final paint = Paint();
    
    // Outer glow
    paint.color = const Color(0xFF00FF00).withOpacity(0.3);
    canvas.drawCircle(
      Offset(size.x / 2, size.y / 2),
      (size.x / 2) * 1.3 * pulse,
      paint,
    );
    
    // Main circle
    paint.color = const Color(0xFF00FF00);
    canvas.drawCircle(
      Offset(size.x / 2, size.y / 2),
      (size.x / 2) * pulse,
      paint,
    );
    
    // P letter
    paint.color = Colors.white;
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'P',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(size.x / 2 - textPainter.width / 2, size.y / 2 - textPainter.height / 2),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= speed * dt;
    
    if (position.x < -50) {
      removeFromParent();
    }
  }
}