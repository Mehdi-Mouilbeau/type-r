import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Explosion extends PositionComponent {
  final bool isLarge;
  double timer = 0;
  final double duration = 0.5;

  Explosion({
    required Vector2 position,
    this.isLarge = false,
  }) : super(
          position: position,
          size: Vector2(isLarge ? 80 : 40, isLarge ? 80 : 40),
          anchor: Anchor.center,
        );

  @override
  void render(Canvas canvas) {
    // Sécurité : pas de rendu si size pas ok
    if (size.x <= 0 || size.y <= 0) return;

    super.render(canvas);

    // Clamp pour éviter opacity < 0 ou > 1
    final double rawProgress = timer / duration;
    final double progress = rawProgress.clamp(0.0, 1.0);

    final double opacity = (1.0 - progress).clamp(0.0, 1.0);
    final double scale = 1.0 + progress * 0.5;

    final paint = Paint();

    final center = Offset(size.x / 2, size.y / 2);

    // Outer ring
    paint.color = Colors.orange.withOpacity((opacity * 0.5).clamp(0.0, 1.0));
    canvas.drawCircle(
      center,
      (size.x / 2) * scale,
      paint,
    );

    // Middle ring
    paint.color = Colors.yellow.withOpacity((opacity * 0.7).clamp(0.0, 1.0));
    canvas.drawCircle(
      center,
      (size.x / 3) * scale,
      paint,
    );

    // Inner core (rayon doit rester >= 0)
    final double coreRadius = ((size.x / 5) * (1.0 - progress * 0.5)).clamp(0.0, double.infinity);
    paint.color = Colors.white.withOpacity(opacity);
    canvas.drawCircle(
      center,
      coreRadius,
      paint,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    timer += dt;

    // Si une frame lag, timer peut dépasser duration d’un coup
    if (timer >= duration) {
      removeFromParent();
    }
  }
}