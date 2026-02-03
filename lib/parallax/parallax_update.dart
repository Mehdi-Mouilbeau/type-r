import 'dart:math';
import 'dart:ui';

import 'package:rtype/game/level_manager.dart';

import 'parallax_background_component.dart';

extension ParallaxUpdate on ParallaxBackgroundComponent {
  void updateParallax(double dt) {
    if (!initialized) return;

    // Stars
    for (final star in stars) {
      star.position.x -= star.speed * dt;
      if (star.position.x < -10) {
        star.position.x = size.x + 10;
        star.position.y = random.nextDouble() * size.y;
      }
    }

    // Nebulas
    for (final nebula in nebulas) {
      nebula.position.x -= nebula.speed * dt;
      if (nebula.position.x < -nebula.radius) {
        nebula.position.x = size.x + nebula.radius;
        nebula.position.y = random.nextDouble() * size.y;
      }
    }

    // Planets
    for (final planet in planets) {
      planet.position.x -= planet.speed * dt;
      if (planet.position.x < -planet.radius * 3) {
        planet.position.x = size.x + planet.radius * 3 + random.nextDouble() * 200;
        planet.position.y = 50 + random.nextDouble() * (size.y - 100);
      }
    }

    // Level 5: Asteroids
    for (final a in asteroids) {
      a.position.x += a.speedX * dt;
      a.position.y += a.speedY * dt;
      a.rotation += a.rotationSpeed * dt;

      if (a.position.y > size.y + a.radius * 2) {
        a.position.x = random.nextDouble() * (size.x + 200) - 100;
        a.position.y = -a.radius - random.nextDouble() * 100;
        a.speedX = -30 + random.nextDouble() * 60;
        a.speedY = 80 + random.nextDouble() * 120;
      }
    }

    // Level 6: Rainbow flash
    if (levelType == LevelType.level6_flashingRainbow) {
      rainbowPhase += dt * 3;
      flashTimer += dt;

      if (flashTimer > 0.3) {
        flashTimer = 0;
        final rainbowColors = [
          const Color(0xFFFF0000),
          const Color(0xFFFF7F00),
          const Color(0xFFFFFF00),
          const Color(0xFF00FF00),
          const Color(0xFF0000FF),
          const Color(0xFF4B0082),
          const Color(0xFF9400D3),
          const Color(0xFFFF1493),
          const Color(0xFF00FFFF),
        ];
        currentFlashColor = rainbowColors[random.nextInt(rainbowColors.length)];
      }
    }

    // Level 7: Mountains
    for (final m in mountains) {
      m.offsetX += m.parallaxSpeed * dt;
    }

    // Level 7: Clouds
    for (final c in clouds) {
      c.position.x -= c.speed * dt;
      if (c.position.x < -c.width) {
        c.position.x = size.x + c.width;
        c.position.y = 20 + random.nextDouble() * (size.y * 0.4);
      }
    }

    // Level 8: Black hole
    if (levelType == LevelType.level8_blackHole && blackHoleCenter != null) {
      blackHoleRotation += dt * 0.5;

      for (final p in bhParticles) {
        p.angle += p.speed * dt;
        p.distance -= dt * 20;

        if (p.distance < 30) {
          p.distance = 200 + random.nextDouble() * 250;
          p.angle = random.nextDouble() * 2 * pi;
        }

        p.position.x = blackHoleCenter!.x + cos(p.angle) * p.distance;
        p.position.y = blackHoleCenter!.y + sin(p.angle) * p.distance * 0.4;
      }
    }

    // Level 9: Crystals
    for (final c in crystals) {
      c.shimmerPhase += dt * 2;
      c.position.x -= 30 * dt;

      if (c.position.x < -c.width) {
        c.position.x = size.x + c.width + random.nextDouble() * 100;
      }
    }

    // Level 10: Warp lines
    if (levelType == LevelType.level10_warpSpeed) {
      final centerX = size.x / 2;
      final centerY = size.y / 2;

      for (final line in warpLines) {
        final angle = atan2(line.start.y - centerY, line.start.x - centerX);
        final sp = line.speed * dt;

        line.start.x += cos(angle) * sp * 0.5;
        line.start.y += sin(angle) * sp * 0.5;
        line.end.x += cos(angle) * sp;
        line.end.y += sin(angle) * sp;

        final dx = line.end.x - centerX;
        final dy = line.end.y - centerY;
        final dist = sqrt(dx * dx + dy * dy);

        if (dist > size.x) {
          final newAngle = random.nextDouble() * 2 * pi;
          final startDist = 10 + random.nextDouble() * 50;
          final length = 100 + random.nextDouble() * 300;

          line.start.x = centerX + cos(newAngle) * startDist;
          line.start.y = centerY + sin(newAngle) * startDist;
          line.end.x = centerX + cos(newAngle) * (startDist + length);
          line.end.y = centerY + sin(newAngle) * (startDist + length);
        }
      }
    }
  }
}