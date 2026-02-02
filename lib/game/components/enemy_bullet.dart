import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../rtype_game.dart';

class EnemyBullet extends PositionComponent with HasGameReference<RTypeGame> {
  static const double bulletSpeed = 300;

  EnemyBullet({required Vector2 position})
      : super(
          position: position,
          size: Vector2(15, 8),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    final paint = Paint();
    
    // Bullet glow
    paint.color = const Color(0xFFFF4500).withOpacity(0.5);
    canvas.drawOval(
      Rect.fromLTWH(-3, -3, size.x + 6, size.y + 6),
      paint,
    );
    
    // Bullet core
    paint.color = const Color(0xFFFF6347);
    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.x, size.y),
      paint,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= bulletSpeed * dt;
    
    if (position.x < -50) {
      removeFromParent();
    }
  }
}