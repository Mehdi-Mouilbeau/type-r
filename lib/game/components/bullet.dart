import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import '../rtype_game.dart';

class Bullet extends PositionComponent with HasGameReference<RTypeGame> {
  static const double bulletSpeed = 600;
  @override
  final double angle;
  late Vector2 velocity;

  Bullet({
    required Vector2 position,
    this.angle = 0,
  }) : super(
    position: position,
    size: Vector2(20, 6),
    anchor: Anchor.center,
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    velocity = Vector2(cos(angle), sin(angle)) * bulletSpeed;
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    final paint = Paint();
    
    // Bullet glow
    paint.color = const Color(0xFF00FFFF).withOpacity(0.5);
    canvas.drawOval(
      Rect.fromLTWH(-5, -5, size.x + 10, size.y + 10),
      paint,
    );
    
    // Bullet core
    paint.color = const Color(0xFFFFFFFF);
    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.x, size.y),
      paint,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;
    
    // Remove when off screen
    if (position.x > game.size.x + 50) {
      removeFromParent();
    }
  }
}