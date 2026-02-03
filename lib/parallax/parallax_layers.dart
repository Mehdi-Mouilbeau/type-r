import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:rtype/game/level_manager.dart';

import 'parallax_background_component.dart';
import 'parallax_models.dart';

extension ParallaxLayers on ParallaxBackgroundComponent {
  void renderLayers(Canvas canvas) {
    if (!initialized) return;

    _drawBackground(canvas);

    switch (levelType) {
      case LevelType.level5_asteroids:
        _drawStarsLayer0(canvas);
        _drawAsteroids(canvas);
        break;

      case LevelType.level6_flashingRainbow:
        _drawRainbowFlash(canvas);
        _drawStarsLayer0(canvas);
        break;

      case LevelType.level7_mountains:
        _drawStarsLayer0(canvas);
        _drawMountains(canvas);
        _drawClouds(canvas);
        break;

      case LevelType.level8_blackHole:
        _drawStarsLayer0(canvas);
        _drawBlackHole(canvas);
        break;

      case LevelType.level9_crystalCave:
        _drawCrystals(canvas);
        _drawStarsLayer0(canvas);
        break;

      case LevelType.level10_warpSpeed:
        _drawWarpLines(canvas);
        break;

      default:
        for (final nebula in nebulas) {
          _drawNebula(canvas, nebula);
        }
        _drawStarsLayer0(canvas);
        for (final planet in planets) {
          _drawPlanet(canvas, planet);
        }
        _drawStarsLayer1(canvas);
    }
  }

  void _drawBackground(Canvas canvas) {
    final paint = Paint();
    List<Color> gradientColors;

    switch (levelType) {
      case LevelType.level1_stars:
        gradientColors = const [
          Color(0xFF0D0D1A),
          Color(0xFF1A1A2E),
          Color(0xFF16213E),
        ];
        break;
      case LevelType.level2_fastStars:
        gradientColors = const [
          Color(0xFF1A0A0A),
          Color(0xFF2D1810),
          Color(0xFF1A1005),
        ];
        break;
      case LevelType.level3_planets:
        gradientColors = const [
          Color(0xFF0A0A1A),
          Color(0xFF15102A),
          Color(0xFF0D1520),
        ];
        break;
      case LevelType.level4_greenTurquoise:
        gradientColors = const [
          Color(0xFF0A1A15),
          Color(0xFF0D2520),
          Color(0xFF051510),
        ];
        break;
      case LevelType.level5_asteroids:
        gradientColors = const [
          Color(0xFF0D0D0D),
          Color(0xFF1A1512),
          Color(0xFF0A0A08),
        ];
        break;
      case LevelType.level6_flashingRainbow:
        gradientColors = const [
          Color(0xFF0A0A15),
          Color(0xFF100A18),
          Color(0xFF0D0D1A),
        ];
        break;
      case LevelType.level7_mountains:
        gradientColors = const [
          Color(0xFF1A3050),
          Color(0xFF2D4A6A),
          Color(0xFF4A6585),
        ];
        break;
      case LevelType.level8_blackHole:
        gradientColors = const [
          Color(0xFF050008),
          Color(0xFF0A0012),
          Color(0xFF050005),
        ];
        break;
      case LevelType.level9_crystalCave:
        gradientColors = const [
          Color(0xFF0A1520),
          Color(0xFF051015),
          Color(0xFF081218),
        ];
        break;
      case LevelType.level10_warpSpeed:
        gradientColors = const [
          Color(0xFF000005),
          Color(0xFF000510),
          Color(0xFF000005),
        ];
        break;
    }

    paint.shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: gradientColors,
    ).createShader(Rect.fromLTWH(0, 0, size.x, size.y));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }

  void _drawStarsLayer0(Canvas canvas) {
    for (final star in stars.where((s) => s.layer == 0)) {
      _drawStar(canvas, star);
    }
  }

  void _drawStarsLayer1(Canvas canvas) {
    for (final star in stars.where((s) => s.layer == 1)) {
      _drawStar(canvas, star);
    }
  }

  void _drawStar(Canvas canvas, Star star) {
    if (star.hasTrail) {
      final trailPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            star.color.withOpacity(0),
            star.color.withOpacity(star.brightness * 0.5),
          ],
        ).createShader(
          Rect.fromLTWH(
            star.position.x,
            star.position.y - star.size / 2,
            star.speed * 0.08,
            star.size,
          ),
        );

      canvas.drawRect(
        Rect.fromLTWH(
          star.position.x,
          star.position.y - star.size / 2,
          star.speed * 0.08,
          star.size,
        ),
        trailPaint,
      );
    }

    final paint = Paint()..color = star.color.withOpacity(star.brightness);
    canvas.drawCircle(Offset(star.position.x, star.position.y), star.size, paint);

    if (star.size > 2) {
      paint.color = star.color.withOpacity(star.brightness * 0.25);
      canvas.drawCircle(
        Offset(star.position.x, star.position.y),
        star.size * 2,
        paint,
      );
    }
  }

  void _drawNebula(Canvas canvas, Nebula nebula) {
    final paint = Paint()
      ..color = nebula.color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    canvas.drawCircle(
      Offset(nebula.position.x, nebula.position.y),
      nebula.radius,
      paint,
    );
  }

  void _drawPlanet(Canvas canvas, Planet planet) {
    final center = Offset(planet.position.x, planet.position.y);

    if (!planet.isMoon) {
      final shadowPaint = Paint()..color = Colors.black.withOpacity(0.4);
      canvas.drawCircle(center + const Offset(5, 5), planet.radius, shadowPaint);
    }

    final bodyPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.5, -0.5),
        colors: planet.colors,
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: planet.radius));

    canvas.drawCircle(center, planet.radius, bodyPaint);

    if (planet.hasRings) {
      final ringPaint = Paint()
        ..color = planet.ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = planet.radius * 0.15;

      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.scale(1.0, 0.3);
      canvas.drawCircle(Offset.zero, planet.radius * 1.8, ringPaint);
      canvas.drawCircle(Offset.zero, planet.radius * 2.2, ringPaint);
      canvas.restore();
    }

    if (planet.isMoon) {
      final craterPaint = Paint()..color = Colors.grey.shade800.withOpacity(0.5);
      final craterOffset = planet.radius * 0.3;

      canvas.drawCircle(
        center + Offset(-craterOffset, -craterOffset * 0.5),
        planet.radius * 0.2,
        craterPaint,
      );

      canvas.drawCircle(
        center + Offset(craterOffset * 0.5, craterOffset),
        planet.radius * 0.15,
        craterPaint,
      );
    }
  }

  // =======================
  // LEVEL 5
  // =======================
  void _drawAsteroids(Canvas canvas) {
    for (final asteroid in asteroids) {
      canvas.save();
      canvas.translate(asteroid.position.x, asteroid.position.y);
      canvas.rotate(asteroid.rotation);

      final paint = Paint()..color = asteroid.color;

      final shadowPaint = Paint()..color = Colors.black.withOpacity(0.3);
      final shadowPath = Path();
      shadowPath.moveTo(asteroid.shape[0].dx + 5, asteroid.shape[0].dy + 5);
      for (final p in asteroid.shape.skip(1)) {
        shadowPath.lineTo(p.dx + 5, p.dy + 5);
      }
      shadowPath.close();
      canvas.drawPath(shadowPath, shadowPaint);

      final path = Path();
      path.moveTo(asteroid.shape[0].dx, asteroid.shape[0].dy);
      for (final p in asteroid.shape.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      path.close();
      canvas.drawPath(path, paint);

      paint.color = asteroid.color.withOpacity(0.5);
      for (int i = 0; i < 3; i++) {
        final cx = (random.nextDouble() - 0.5) * asteroid.radius;
        final cy = (random.nextDouble() - 0.5) * asteroid.radius;
        canvas.drawCircle(Offset(cx, cy), asteroid.radius * 0.1, paint);
      }

      canvas.restore();
    }
  }

  // =======================
  // LEVEL 6
  // =======================
  void _drawRainbowFlash(Canvas canvas) {
    final flashPaint = Paint()..color = currentFlashColor.withOpacity(0.15);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), flashPaint);
  }

  // =======================
  // LEVEL 7
  // =======================
  void _drawMountains(Canvas canvas) {
    for (final m in mountains) {
      final paint = Paint()..color = m.color;
      final offsetX = m.offsetX % (size.x * 2);

      for (int repeat = 0; repeat < 2; repeat++) {
        final startX = -offsetX + repeat * size.x * 2;

        final path = Path();
        path.moveTo(startX + m.peaks[0].dx, m.peaks[0].dy);
        for (final peak in m.peaks.skip(1)) {
          path.lineTo(startX + peak.dx, peak.dy);
        }
        path.close();
        canvas.drawPath(path, paint);
      }
    }
  }

  void _drawClouds(Canvas canvas) {
    for (final c in clouds) {
      final paint = Paint()..color = Colors.white.withOpacity(c.opacity);

      final x = c.position.x;
      final y = c.position.y;

      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: c.width, height: c.height),
        paint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x - c.width * 0.3, y + c.height * 0.1),
          width: c.width * 0.6,
          height: c.height * 0.8,
        ),
        paint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x + c.width * 0.3, y - c.height * 0.1),
          width: c.width * 0.7,
          height: c.height * 0.9,
        ),
        paint,
      );
    }
  }

  // =======================
  // LEVEL 8
  // =======================
  void _drawBlackHole(Canvas canvas) {
    if (blackHoleCenter == null) return;
    final center = Offset(blackHoleCenter!.x, blackHoleCenter!.y);

    for (int i = 5; i > 0; i--) {
      final radius = 30.0 + i * 40;

      final paint = Paint()
        ..shader = SweepGradient(
          center: Alignment.center,
          colors: [
            const Color(0xFFFF4500).withOpacity(0.3),
            const Color(0xFFFFD700).withOpacity(0.5),
            const Color(0xFFFF4500).withOpacity(0.3),
            const Color(0xFF9400D3).withOpacity(0.4),
            const Color(0xFFFF4500).withOpacity(0.3),
          ],
          transform: GradientRotation(blackHoleRotation + i * 0.5),
        ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.scale(1.0, 0.4);
      canvas.translate(-center.dx, -center.dy);
      canvas.drawCircle(center, radius, paint);
      canvas.restore();
    }

    for (final p in bhParticles) {
      final paint = Paint()..color = p.color.withOpacity(0.8);
      canvas.drawCircle(Offset(p.position.x, p.position.y), p.size, paint);
    }

    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.black,
          Colors.black,
          const Color(0xFF4B0082).withOpacity(0.5),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 0.8, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: 60));

    canvas.drawCircle(center, 60, haloPaint);
  }

  // =======================
  // LEVEL 9
  // =======================
  void _drawCrystals(Canvas canvas) {
    for (final c in crystals) {
      final glowPaint = Paint()
        ..color = c.color.withOpacity(0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);

      final shimmer = 0.7 + 0.3 * sin(c.shimmerPhase);
      final path = Path();

      if (c.isTop) {
        final baseY = c.position.y;
        final tipY = baseY + c.height;

        path.moveTo(c.position.x - c.width / 2, baseY);
        path.lineTo(c.position.x, tipY);
        path.lineTo(c.position.x + c.width / 2, baseY);
        path.close();

        canvas.drawPath(path, glowPaint);

        final paint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              c.color.withOpacity(0.9 * shimmer),
              c.color.withOpacity(0.5 * shimmer),
              Colors.white.withOpacity(0.8 * shimmer),
            ],
          ).createShader(Rect.fromLTWH(
            c.position.x - c.width / 2,
            baseY,
            c.width,
            c.height,
          ));

        canvas.drawPath(path, paint);
      } else {
        final baseY = c.position.y;
        final tipY = baseY - c.height;

        path.moveTo(c.position.x - c.width / 2, baseY);
        path.lineTo(c.position.x, tipY);
        path.lineTo(c.position.x + c.width / 2, baseY);
        path.close();

        canvas.drawPath(path, glowPaint);

        final paint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              c.color.withOpacity(0.9 * shimmer),
              c.color.withOpacity(0.5 * shimmer),
              Colors.white.withOpacity(0.8 * shimmer),
            ],
          ).createShader(Rect.fromLTWH(
            c.position.x - c.width / 2,
            tipY,
            c.width,
            c.height,
          ));

        canvas.drawPath(path, paint);
      }

      final highlightPaint = Paint()..color = Colors.white.withOpacity(0.5 * shimmer);
      final highlightPath = Path();

      if (c.isTop) {
        highlightPath.moveTo(c.position.x - c.width * 0.3, c.position.y);
        highlightPath.lineTo(c.position.x - c.width * 0.1, c.position.y + c.height * 0.6);
        highlightPath.lineTo(c.position.x - c.width * 0.2, c.position.y);
      } else {
        highlightPath.moveTo(c.position.x - c.width * 0.3, c.position.y);
        highlightPath.lineTo(c.position.x - c.width * 0.1, c.position.y - c.height * 0.6);
        highlightPath.lineTo(c.position.x - c.width * 0.2, c.position.y);
      }

      highlightPath.close();
      canvas.drawPath(highlightPath, highlightPaint);
    }
  }

  // =======================
  // LEVEL 10
  // =======================
  void _drawWarpLines(Canvas canvas) {
    for (final line in warpLines) {
      final paint = Paint()
        ..color = line.color
        ..strokeWidth = line.thickness
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(
        Offset(line.start.x, line.start.y),
        Offset(line.end.x, line.end.y),
        paint,
      );
    }

    final centerPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white,
          Colors.white.withOpacity(0.8),
          const Color(0xFF00FFFF).withOpacity(0.5),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.x / 2, size.y / 2),
        radius: 100,
      ));

    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 100, centerPaint);
  }
}