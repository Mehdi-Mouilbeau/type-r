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

      case LevelType.level11_underwater:
        _drawUnderwaterScene(canvas);
        break;

      case LevelType.level12_storm:
        _drawStormScene(canvas);
        break;

      case LevelType.level13_city:
        _drawCityScene(canvas);
        break;

      case LevelType.level14_aliens:
        _drawAlienScene(canvas);
        break;
      case LevelType.level15_horror:
        _drawHorrorScene(canvas);
        break;

      case LevelType.level16_forest:
        _drawForestScene(canvas);
        break;

      case LevelType.level17_medieval:
        _drawMedievalScene(canvas);
        break;

      case LevelType.level18_dinosaurs:
        _drawDinosaurScene(canvas);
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

  // ============================================
  // RENDU NIVEAU SOUS-MARIN
  // ============================================
  void _drawUnderwaterScene(Canvas canvas) {
    // Effet de rayons de lumiere depuis la surface
    _drawLightRays(canvas);

    // Coraux en arriere-plan
    for (final coral in corals) {
      _drawCoral(canvas, coral);
    }

    // Creatures marines
    for (final creature in seaCreatures) {
      _drawSeaCreature(canvas, creature);
    }

    // Algues
    for (final seaweed in seaweeds) {
      _drawSeaweed(canvas, seaweed);
    }

    // Bulles
    for (final bubble in bubbles) {
      _drawBubble(canvas, bubble);
    }

    // Plancton lumineux
    _drawStarsLayer0(canvas);

    // Effet de distorsion de l'eau
    _drawWaterOverlay(canvas);
  }

  void _drawLightRays(Canvas canvas) {
    final paint = Paint();
    for (int i = 0; i < 5; i++) {
      final startX = size.x * 0.2 + i * size.x * 0.15;
      final rayWidth = 30 + sin(waterWavePhase + i) * 10;

      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF87CEEB).withOpacity(0.15),
          const Color(0xFF87CEEB).withOpacity(0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(startX, 0, rayWidth, size.y * 0.8));

      final path = Path();
      path.moveTo(startX, 0);
      path.lineTo(startX + rayWidth, 0);
      path.lineTo(startX + rayWidth + 50, size.y * 0.8);
      path.lineTo(startX - 30, size.y * 0.8);
      path.close();

      canvas.drawPath(path, paint);
    }
  }

  void _drawCoral(Canvas canvas, CoralReef coral) {
    final paint = Paint()..color = coral.color;

    switch (coral.type) {
      case 0: // Corail en branche
        _drawBranchCoral(canvas, coral, paint);
        break;
      case 1: // Corail cerveau
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(
              coral.position.x,
              coral.position.y - coral.height / 2,
            ),
            width: coral.width,
            height: coral.height * 0.8,
          ),
          paint,
        );
        break;
      case 2: // Corail tube
        for (int i = 0; i < 5; i++) {
          final tubeX = coral.position.x + (i - 2) * coral.width * 0.15;
          final tubeHeight = coral.height * (0.6 + random.nextDouble() * 0.4);
          paint.color = coral.color.withOpacity(0.8 + i * 0.04);
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(
                tubeX - 5,
                coral.position.y - tubeHeight,
                10,
                tubeHeight,
              ),
              const Radius.circular(5),
            ),
            paint,
          );
        }
        break;
      case 3: // Corail plat
        final path = Path();
        path.moveTo(coral.position.x - coral.width / 2, coral.position.y);
        path.quadraticBezierTo(
          coral.position.x - coral.width * 0.3,
          coral.position.y - coral.height,
          coral.position.x,
          coral.position.y - coral.height * 0.8,
        );
        path.quadraticBezierTo(
          coral.position.x + coral.width * 0.3,
          coral.position.y - coral.height,
          coral.position.x + coral.width / 2,
          coral.position.y,
        );
        path.close();
        canvas.drawPath(path, paint);
        break;
    }
  }

  void _drawBranchCoral(Canvas canvas, CoralReef coral, Paint paint) {
    void drawBranch(
      double x,
      double y,
      double length,
      double angle,
      int depth,
    ) {
      if (depth <= 0 || length < 5) return;

      final endX = x + cos(angle) * length;
      final endY = y + sin(angle) * length;

      paint.strokeWidth = depth * 2.0;
      paint.style = PaintingStyle.stroke;
      canvas.drawLine(Offset(x, y), Offset(endX, endY), paint);

      drawBranch(endX, endY, length * 0.7, angle - 0.5, depth - 1);
      drawBranch(endX, endY, length * 0.7, angle + 0.5, depth - 1);
    }

    paint.style = PaintingStyle.stroke;
    drawBranch(
      coral.position.x,
      coral.position.y,
      coral.height * 0.4,
      -pi / 2,
      4,
    );
    paint.style = PaintingStyle.fill;
  }

  void _drawSeaCreature(Canvas canvas, SeaCreature creature) {
    final paint = Paint()..color = creature.color;

    canvas.save();
    canvas.translate(creature.position.x, creature.position.y);
    if (!creature.facingLeft) {
      canvas.scale(-1, 1);
    }

    switch (creature.type) {
      case 0: // Poisson
        _drawFish(canvas, paint, creature);
        break;
      case 1: // Meduse
        _drawJellyfish(canvas, paint, creature);
        break;
      case 2: // Raie
        _drawRay(canvas, paint, creature);
        break;
      case 3: // Dauphin
        _drawDolphin(canvas, paint, creature);
        break;
      case 4: // Tortue
        _drawTurtle(canvas, paint, creature);
        break;
    }

    canvas.restore();
  }

  void _drawFish(Canvas canvas, Paint paint, SeaCreature creature) {
    final s = creature.size;
    final tailWag = sin(creature.animPhase) * 0.3;

    // Corps
    final bodyPath = Path();
    bodyPath.moveTo(s * 0.8, 0);
    bodyPath.quadraticBezierTo(s * 0.5, -s * 0.3, 0, 0);
    bodyPath.quadraticBezierTo(s * 0.5, s * 0.3, s * 0.8, 0);
    canvas.drawPath(bodyPath, paint);

    // Queue
    paint.color = creature.color.withOpacity(0.8);
    final tailPath = Path();
    tailPath.moveTo(s * 0.75, 0);
    tailPath.lineTo(s + tailWag * s * 0.2, -s * 0.25);
    tailPath.lineTo(s + tailWag * s * 0.2, s * 0.25);
    tailPath.close();
    canvas.drawPath(tailPath, paint);

    // Oeil
    paint.color = Colors.white;
    canvas.drawCircle(Offset(s * 0.2, -s * 0.05), s * 0.08, paint);
    paint.color = Colors.black;
    canvas.drawCircle(Offset(s * 0.18, -s * 0.05), s * 0.04, paint);
  }

  void _drawJellyfish(Canvas canvas, Paint paint, SeaCreature creature) {
    final s = creature.size;
    final pulse = sin(creature.animPhase) * 0.1;

    // Dome
    paint.color = creature.color.withOpacity(0.6);
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset.zero,
        width: s * (1 + pulse),
        height: s * 0.6,
      ),
      pi,
      pi,
      true,
      paint,
    );

    // Tentacules
    paint.color = creature.color.withOpacity(0.4);
    paint.strokeWidth = 2;
    paint.style = PaintingStyle.stroke;
    for (int i = 0; i < 6; i++) {
      final startX = -s * 0.4 + i * s * 0.16;
      final path = Path();
      path.moveTo(startX, 0);
      for (int j = 1; j <= 4; j++) {
        path.quadraticBezierTo(
          startX + sin(creature.animPhase + j) * 10,
          j * s * 0.2,
          startX + sin(creature.animPhase + j + 0.5) * 8,
          j * s * 0.25,
        );
      }
      canvas.drawPath(path, paint);
    }
    paint.style = PaintingStyle.fill;
  }

  void _drawRay(Canvas canvas, Paint paint, SeaCreature creature) {
    final s = creature.size;
    final wingFlap = sin(creature.animPhase) * 0.2;

    // Corps
    final bodyPath = Path();
    bodyPath.moveTo(s * 0.8, 0);
    bodyPath.quadraticBezierTo(
      s * 0.4,
      -s * (0.5 + wingFlap),
      -s * 0.3,
      -s * 0.1,
    );
    bodyPath.lineTo(-s * 0.5, 0);
    bodyPath.lineTo(-s * 0.3, s * 0.1);
    bodyPath.quadraticBezierTo(s * 0.4, s * (0.5 + wingFlap), s * 0.8, 0);
    canvas.drawPath(bodyPath, paint);

    // Queue
    paint.strokeWidth = 3;
    paint.style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(s * 0.7, 0),
      Offset(s * 1.2, sin(creature.animPhase) * s * 0.1),
      paint,
    );
    paint.style = PaintingStyle.fill;
  }

  void _drawDolphin(Canvas canvas, Paint paint, SeaCreature creature) {
    final s = creature.size;

    // Corps
    final bodyPath = Path();
    bodyPath.moveTo(-s * 0.5, 0);
    bodyPath.quadraticBezierTo(-s * 0.2, -s * 0.25, s * 0.3, -s * 0.1);
    bodyPath.quadraticBezierTo(s * 0.5, -s * 0.15, s * 0.6, 0);
    bodyPath.quadraticBezierTo(s * 0.5, s * 0.15, s * 0.3, s * 0.1);
    bodyPath.quadraticBezierTo(-s * 0.2, s * 0.2, -s * 0.5, 0);
    canvas.drawPath(bodyPath, paint);

    // Nageoire dorsale
    final finPath = Path();
    finPath.moveTo(s * 0.1, -s * 0.1);
    finPath.lineTo(s * 0.2, -s * 0.3);
    finPath.lineTo(s * 0.3, -s * 0.1);
    canvas.drawPath(finPath, paint);

    // Oeil
    paint.color = Colors.black;
    canvas.drawCircle(Offset(s * 0.4, -s * 0.02), s * 0.03, paint);
  }

  void _drawTurtle(Canvas canvas, Paint paint, SeaCreature creature) {
    final s = creature.size;
    final legMove = sin(creature.animPhase) * 0.2;

    // Carapace
    paint.color = Color.lerp(creature.color, Colors.brown, 0.3)!;
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: s * 0.8, height: s * 0.5),
      paint,
    );

    // Tete
    paint.color = creature.color;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.5, 0),
        width: s * 0.25,
        height: s * 0.2,
      ),
      paint,
    );

    // Pattes
    for (int i = 0; i < 4; i++) {
      final isTop = i < 2;
      final isFront = i % 2 == 0;
      final x = isFront ? -s * 0.25 : s * 0.2;
      final y = (isTop ? -1 : 1) * s * 0.25;
      final legAngle = (isFront ? -1 : 1) * legMove;

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x + legAngle * s * 0.1, y),
          width: s * 0.2,
          height: s * 0.1,
        ),
        paint,
      );
    }
  }

  void _drawSeaweed(Canvas canvas, Seaweed seaweed) {
    final paint = Paint()
      ..color = seaweed.color
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(seaweed.position.x, seaweed.position.y);

    final segmentHeight = seaweed.height / seaweed.segments;
    for (int i = 0; i < seaweed.segments; i++) {
      final y = seaweed.position.y - (i + 1) * segmentHeight;
      final sway = sin(seaweed.swayPhase + i * 0.5) * (10 + i * 3);

      path.quadraticBezierTo(
        seaweed.position.x + sway,
        y + segmentHeight * 0.5,
        seaweed.position.x + sway * 0.8,
        y,
      );
    }

    canvas.drawPath(path, paint);
  }

  void _drawBubble(Canvas canvas, Bubble bubble) {
    final paint = Paint();

    // Bulle principale
    paint.color = Colors.white.withOpacity(bubble.opacity * 0.3);
    canvas.drawCircle(
      Offset(bubble.position.x, bubble.position.y),
      bubble.radius,
      paint,
    );

    // Reflet
    paint.color = Colors.white.withOpacity(bubble.opacity * 0.6);
    canvas.drawCircle(
      Offset(
        bubble.position.x - bubble.radius * 0.3,
        bubble.position.y - bubble.radius * 0.3,
      ),
      bubble.radius * 0.3,
      paint,
    );
  }

  void _drawWaterOverlay(Canvas canvas) {
    final paint = Paint()..color = const Color(0xFF006994).withOpacity(0.1);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }

  // ============================================
  // RENDU NIVEAU TEMPETE
  // ============================================
  void _drawStormScene(Canvas canvas) {
    // Flash d'eclair global
    if (stormFlashOpacity > 0) {
      final flashPaint = Paint()
        ..color = Colors.white.withOpacity(stormFlashOpacity * 0.3);
      canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), flashPaint);
    }

    // Nuages
    for (final cloud in stormClouds) {
      _drawStormCloud(canvas, cloud);
    }

    // Tornade
    if (tornado != null) {
      _drawTornado(canvas, tornado!);
    }

    // Eclairs
    for (final lightning in lightnings) {
      if (lightning.active) {
        _drawLightning(canvas, lightning);
      }
    }

    // Debris
    for (final d in debris) {
      _drawDebris(canvas, d);
    }

    // Pluie
    _drawRain(canvas);
  }

  void _drawStormCloud(Canvas canvas, StormCloud cloud) {
    final paint = Paint()
      ..color = Color.lerp(
        const Color(0xFF2F4F4F),
        const Color(0xFF1A1A1A),
        cloud.darkness,
      )!;

    // Plusieurs cercles pour former le nuage
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cloud.position.x, cloud.position.y),
        width: cloud.width,
        height: cloud.height,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(
          cloud.position.x - cloud.width * 0.3,
          cloud.position.y + cloud.height * 0.1,
        ),
        width: cloud.width * 0.7,
        height: cloud.height * 0.8,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(
          cloud.position.x + cloud.width * 0.35,
          cloud.position.y + cloud.height * 0.05,
        ),
        width: cloud.width * 0.6,
        height: cloud.height * 0.7,
      ),
      paint,
    );
  }

  void _drawTornado(Canvas canvas, Tornado t) {
    final paint = Paint();

    // Dessiner la tornade comme une spirale
    for (int i = 0; i < 20; i++) {
      final y = t.position.y - t.height * 0.5 + i * (t.height / 20);
      final widthAtY = t.width * (0.2 + (i / 20) * 0.8);
      final sway = sin(t.swayPhase + i * 0.2) * 20;

      paint.color = Color.lerp(
        const Color(0xFF4A4A4A),
        const Color(0xFF2A2A2A),
        i / 20,
      )!.withOpacity(0.6);

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(t.position.x + sway, y),
          width: widthAtY,
          height: 10,
        ),
        paint,
      );
    }

    // Debris dans la tornade
    paint.color = const Color(0xFF4A3A2A);
    for (int i = 0; i < 15; i++) {
      final angle = t.rotation + i * (2 * pi / 15);
      final dist = 10 + (i % 5) * 8;
      final y = t.position.y - t.height * 0.3 + (i * 20) % (t.height.toInt());

      canvas.drawCircle(
        Offset(t.position.x + cos(angle) * dist, y + sin(angle) * 5),
        2 + random.nextDouble() * 3,
        paint,
      );
    }
  }

  void _drawLightning(Canvas canvas, Lightning lightning) {
    if (lightning.points.isEmpty) return;

    final paint = Paint()
      ..color = Colors.white.withOpacity(lightning.brightness)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(lightning.points[0].dx, lightning.points[0].dy);
    for (final point in lightning.points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }

    // Lueur
    paint.strokeWidth = 8;
    paint.color = const Color(
      0xFF87CEEB,
    ).withOpacity(lightning.brightness * 0.5);
    canvas.drawPath(path, paint);

    // Eclair principal
    paint.strokeWidth = 3;
    paint.color = Colors.white.withOpacity(lightning.brightness);
    canvas.drawPath(path, paint);
  }

  void _drawDebris(Canvas canvas, Debris d) {
    canvas.save();
    canvas.translate(d.position.x, d.position.y);
    canvas.rotate(d.rotation);

    final paint = Paint();

    switch (d.type) {
      case 0: // Feuille
        paint.color = const Color(0xFF228B22);
        final leafPath = Path();
        leafPath.moveTo(0, -d.size);
        leafPath.quadraticBezierTo(d.size, 0, 0, d.size);
        leafPath.quadraticBezierTo(-d.size, 0, 0, -d.size);
        canvas.drawPath(leafPath, paint);
        break;
      case 1: // Branche
        paint.color = const Color(0xFF8B4513);
        paint.strokeWidth = 3;
        paint.style = PaintingStyle.stroke;
        canvas.drawLine(Offset(-d.size, 0), Offset(d.size, 0), paint);
        canvas.drawLine(
          Offset(d.size * 0.3, 0),
          Offset(d.size * 0.6, -d.size * 0.4),
          paint,
        );
        break;
      case 2: // Papier
        paint.color = const Color(0xFFF5F5DC);
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: d.size,
            height: d.size * 0.7,
          ),
          paint,
        );
        break;
    }

    canvas.restore();
  }

  void _drawRain(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xFF87CEEB).withOpacity(0.4)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (final drop in rainDrops) {
      final endX = drop.position.x + cos(drop.angle + pi / 2) * drop.length;
      final endY = drop.position.y + sin(drop.angle + pi / 2) * drop.length;

      canvas.drawLine(
        Offset(drop.position.x, drop.position.y),
        Offset(endX, endY),
        paint,
      );
    }
  }

  // ============================================
  // RENDU NIVEAU VILLE
  // ============================================
  void _drawCityScene(Canvas canvas) {
    // Etoiles/ciel
    _drawStarsLayer0(canvas);

    // Batiments par ordre de parallax (arriere vers avant)
    final sortedBuildings = List<Building>.from(buildings)
      ..sort((a, b) => a.parallaxSpeed.compareTo(b.parallaxSpeed));

    for (final building in sortedBuildings) {
      _drawBuilding(canvas, building);
    }

    // Sol/route
    _drawRoad(canvas);

    // Lampadaires
    for (final light in streetLights) {
      _drawStreetLight(canvas, light);
    }

    // Voitures
    for (final car in cars) {
      _drawCar(canvas, car);
    }
  }

  void _drawBuilding(Canvas canvas, Building building) {
    final paint = Paint();

    // Corps du batiment
    paint.color = building.color;
    canvas.drawRect(
      Rect.fromLTWH(
        building.position.x,
        building.position.y,
        building.width,
        building.height,
      ),
      paint,
    );

    // Fenetres
    final windowWidth = building.width / (building.windowCols + 1);
    final windowHeight = building.height / (building.windowRows + 2);
    final windowPadX = windowWidth * 0.3;
    final windowPadY = windowHeight * 0.4;

    for (int row = 0; row < building.windowRows; row++) {
      for (int col = 0; col < building.windowCols; col++) {
        final index = row * building.windowCols + col;
        final isOn =
            index < building.lightsOn.length && building.lightsOn[index];

        final x = building.position.x + windowPadX + col * windowWidth;
        final y = building.position.y + windowPadY + row * windowHeight;

        // Lueur si allumee
        if (isOn) {
          final glowPaint = Paint()
            ..color = building.windowColor.withOpacity(0.2)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
          canvas.drawRect(
            Rect.fromLTWH(
              x - 2,
              y - 2,
              windowWidth * 0.6 + 4,
              windowHeight * 0.5 + 4,
            ),
            glowPaint,
          );
        }

        // Fenetre
        paint.color = isOn
            ? building.windowColor.withOpacity(
                0.8 + sin(cityLightFlicker + index) * 0.1,
              )
            : const Color(0xFF1A1A2E);
        canvas.drawRect(
          Rect.fromLTWH(x, y, windowWidth * 0.6, windowHeight * 0.5),
          paint,
        );
      }
    }

    // Antenne
    if (building.hasAntenna) {
      paint.color = const Color(0xFF666666);
      paint.strokeWidth = 2;
      paint.style = PaintingStyle.stroke;
      final antennaX = building.position.x + building.width / 2;
      canvas.drawLine(
        Offset(antennaX, building.position.y),
        Offset(antennaX, building.position.y - 30),
        paint,
      );
      // Lumiere rouge clignotante
      paint.style = PaintingStyle.fill;
      paint.color = cityLightFlicker.toInt() % 2 == 0
          ? Colors.red
          : Colors.red.withOpacity(0.3);
      canvas.drawCircle(Offset(antennaX, building.position.y - 30), 3, paint);
    }

    // Toit special
    if (building.hasRooftop) {
      paint.color = const Color(0xFF4A4A6A);
      canvas.drawRect(
        Rect.fromLTWH(
          building.position.x + building.width * 0.3,
          building.position.y - 15,
          building.width * 0.4,
          15,
        ),
        paint,
      );
    }
  }

  void _drawRoad(Canvas canvas) {
    final paint = Paint();

    // Route
    paint.color = const Color(0xFF2A2A2A);
    canvas.drawRect(Rect.fromLTWH(0, size.y - 30, size.x, 30), paint);

    // Ligne centrale
    paint.color = const Color(0xFFFFFF00);
    for (double x = 0; x < size.x; x += 40) {
      canvas.drawRect(Rect.fromLTWH(x, size.y - 16, 20, 2), paint);
    }
  }

  void _drawStreetLight(Canvas canvas, StreetLight light) {
    final paint = Paint();

    // Poteau
    paint.color = const Color(0xFF444444);
    paint.strokeWidth = 4;
    canvas.drawLine(
      Offset(light.position.x, light.position.y),
      Offset(light.position.x, light.position.y - light.height),
      paint,
    );

    // Bras
    canvas.drawLine(
      Offset(light.position.x, light.position.y - light.height),
      Offset(light.position.x + 15, light.position.y - light.height + 5),
      paint,
    );

    if (light.isOn) {
      // Lueur
      final glowPaint = Paint()
        ..shader =
            RadialGradient(
              colors: [
                const Color(0xFFFFFF99).withOpacity(0.3),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(
                  light.position.x + 15,
                  light.position.y - light.height + 10,
                ),
                radius: light.glowRadius,
              ),
            );
      canvas.drawCircle(
        Offset(light.position.x + 15, light.position.y - light.height + 10),
        light.glowRadius,
        glowPaint,
      );

      // Ampoule
      paint.color = const Color(0xFFFFFF99);
      canvas.drawCircle(
        Offset(light.position.x + 15, light.position.y - light.height + 5),
        5,
        paint,
      );
    }
  }

  void _drawCar(Canvas canvas, Car car) {
    final paint = Paint();

    // Carrosserie
    paint.color = car.color;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(car.position.x, car.position.y - 12, car.width, 10),
        const Radius.circular(3),
      ),
      paint,
    );

    // Toit
    paint.color = car.color.withOpacity(0.8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          car.position.x + car.width * 0.2,
          car.position.y - 18,
          car.width * 0.5,
          8,
        ),
        const Radius.circular(2),
      ),
      paint,
    );

    // Roues
    paint.color = const Color(0xFF1A1A1A);
    canvas.drawCircle(
      Offset(car.position.x + car.width * 0.2, car.position.y - 2),
      5,
      paint,
    );
    canvas.drawCircle(
      Offset(car.position.x + car.width * 0.8, car.position.y - 2),
      5,
      paint,
    );

    // Phares
    if (car.headlightsOn) {
      paint.color = const Color(0xFFFFFF99);
      canvas.drawCircle(
        Offset(car.position.x - 2, car.position.y - 8),
        3,
        paint,
      );

      // Faisceau
      final beamPaint = Paint()
        ..shader =
            LinearGradient(
              colors: [
                const Color(0xFFFFFF99).withOpacity(0.3),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromLTWH(car.position.x - 60, car.position.y - 15, 60, 14),
            );

      final beamPath = Path();
      beamPath.moveTo(car.position.x - 2, car.position.y - 5);
      beamPath.lineTo(car.position.x - 60, car.position.y - 15);
      beamPath.lineTo(car.position.x - 60, car.position.y - 1);
      beamPath.close();
      canvas.drawPath(beamPath, beamPaint);
    }

    // Feux arriere
    paint.color = const Color(0xFFFF0000).withOpacity(0.8);
    canvas.drawCircle(
      Offset(car.position.x + car.width + 1, car.position.y - 8),
      2,
      paint,
    );
  }

  // ============================================
  // RENDU NIVEAU ALIENS
  // ============================================
  void _drawAlienScene(Canvas canvas) {
    // Atmosphere alien
    _drawAlienAtmosphere(canvas);

    // Etoiles
    _drawStarsLayer0(canvas);

    // Portail
    if (alienPortal != null) {
      _drawAlienPortal(canvas, alienPortal!);
    }

    // Rochers flottants
    for (final rock in floatingRocks) {
      _drawFloatingRock(canvas, rock);
    }

    // OVNIs
    for (final ufo in ufos) {
      _drawUfo(canvas, ufo);
    }

    // Plantes alien
    for (final plant in alienPlants) {
      _drawAlienPlant(canvas, plant);
    }

    // Orbes d'energie
    for (final orb in energyOrbs) {
      _drawEnergyOrb(canvas, orb);
    }
  }

  void _drawAlienAtmosphere(Canvas canvas) {
    // Brume coloree
    final paint = Paint();
    for (int i = 0; i < 3; i++) {
      final y = size.y * (0.6 + i * 0.15);
      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          const Color(
            0xFF32CD32,
          ).withOpacity(0.05 + sin(alienAtmospherePhase + i) * 0.02),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, y - 50, size.x, 100));
      canvas.drawRect(Rect.fromLTWH(0, y - 50, size.x, 100), paint);
    }
  }

  void _drawAlienPortal(Canvas canvas, AlienPortal portal) {
    canvas.save();
    canvas.translate(portal.position.x, portal.position.y);
    canvas.rotate(portal.rotation);

    final paint = Paint();

    // Anneaux du portail
    for (int i = 4; i > 0; i--) {
      final radius = portal.radius * (i / 4);
      paint.style = PaintingStyle.stroke;
      paint.strokeWidth = 5;
      paint.color = portal.colors[i % portal.colors.length].withOpacity(0.6);
      canvas.drawCircle(Offset.zero, radius, paint);
    }

    // Centre du portail
    paint.style = PaintingStyle.fill;
    paint.shader =
        RadialGradient(
          colors: [
            portal.colors[0].withOpacity(0.8),
            portal.colors[1].withOpacity(0.4),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(center: Offset.zero, radius: portal.radius * 0.5),
        );
    canvas.drawCircle(Offset.zero, portal.radius * 0.5, paint);

    // Particules sortant du portail
    paint.shader = null;
    for (int i = 0; i < 8; i++) {
      final angle = portal.rotation * 2 + i * (2 * pi / 8);
      final dist = portal.radius * 0.3 + sin(alienAtmospherePhase + i) * 20;
      paint.color = portal.colors[i % portal.colors.length].withOpacity(0.7);
      canvas.drawCircle(
        Offset(cos(angle) * dist, sin(angle) * dist),
        3 + sin(alienAtmospherePhase + i * 0.5) * 2,
        paint,
      );
    }

    canvas.restore();
  }

  void _drawUfo(Canvas canvas, Ufo ufo) {
    final paint = Paint();
    final hover = sin(ufo.hoverPhase) * 5;

    // Rayon tracteur
    if (ufo.hasBeam && ufo.beamOpacity > 0) {
      paint.shader =
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ufo.lightColor.withOpacity(ufo.beamOpacity * 0.4),
              ufo.lightColor.withOpacity(ufo.beamOpacity * 0.1),
            ],
          ).createShader(
            Rect.fromLTWH(
              ufo.position.x - ufo.radius * 0.3,
              ufo.position.y + hover,
              ufo.radius * 0.6,
              size.y - ufo.position.y,
            ),
          );

      final beamPath = Path();
      beamPath.moveTo(
        ufo.position.x - ufo.radius * 0.2,
        ufo.position.y + hover,
      );
      beamPath.lineTo(
        ufo.position.x + ufo.radius * 0.2,
        ufo.position.y + hover,
      );
      beamPath.lineTo(ufo.position.x + ufo.radius, size.y);
      beamPath.lineTo(ufo.position.x - ufo.radius, size.y);
      beamPath.close();
      canvas.drawPath(beamPath, paint);
    }

    paint.shader = null;

    // Dome superieur
    paint.color = const Color(0xFF87CEEB).withOpacity(0.6);
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(
          ufo.position.x,
          ufo.position.y - ufo.radius * 0.15 + hover,
        ),
        width: ufo.radius * 0.8,
        height: ufo.radius * 0.6,
      ),
      pi,
      pi,
      true,
      paint,
    );

    // Corps principal
    paint.color = const Color(0xFF708090);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(ufo.position.x, ufo.position.y + hover),
        width: ufo.radius * 2,
        height: ufo.radius * 0.5,
      ),
      paint,
    );

    // Lumieres
    paint.color = ufo.lightColor;
    for (int i = 0; i < 6; i++) {
      final angle = i * (2 * pi / 6) + alienAtmospherePhase;
      final lightX = ufo.position.x + cos(angle) * ufo.radius * 0.7;
      final lightY = ufo.position.y + hover + sin(angle) * ufo.radius * 0.15;

      // Lueur
      final glowPaint = Paint()
        ..color = ufo.lightColor.withOpacity(0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
      canvas.drawCircle(Offset(lightX, lightY), 6, glowPaint);

      canvas.drawCircle(Offset(lightX, lightY), 3, paint);
    }
  }

  void _drawAlienPlant(Canvas canvas, AlienPlant plant) {
    final paint = Paint();

    canvas.save();
    canvas.translate(plant.position.x, plant.position.y);

    switch (plant.type) {
      case 0: // Tentacule bioluminescent
        _drawTentaclePlant(canvas, paint, plant);
        break;
      case 1: // Champignon alien
        _drawMushroomPlant(canvas, paint, plant);
        break;
      case 2: // Cristal organique
        _drawCrystalPlant(canvas, paint, plant);
        break;
      case 3: // Fleur alien
        _drawAlienFlower(canvas, paint, plant);
        break;
    }

    canvas.restore();
  }

  void _drawTentaclePlant(Canvas canvas, Paint paint, AlienPlant plant) {
    paint.color = plant.color;
    paint.strokeWidth = 4;
    paint.style = PaintingStyle.stroke;
    paint.strokeCap = StrokeCap.round;

    for (int i = 0; i < 3; i++) {
      final sway = sin(plant.swayPhase + i * 0.7) * 15;
      final path = Path();
      path.moveTo(i * 8 - 8, 0);
      path.quadraticBezierTo(
        i * 8 - 8 + sway,
        -plant.height * 0.5,
        i * 8 - 8 + sway * 1.5,
        -plant.height,
      );
      canvas.drawPath(path, paint);

      // Bout lumineux
      paint.style = PaintingStyle.fill;
      paint.color = plant.color.withOpacity(0.8);
      canvas.drawCircle(
        Offset(i * 8 - 8 + sway * 1.5, -plant.height),
        4 + sin(plant.swayPhase) * 2,
        paint,
      );
      paint.style = PaintingStyle.stroke;
      paint.color = plant.color;
    }
  }

  void _drawMushroomPlant(Canvas canvas, Paint paint, AlienPlant plant) {
    // Tige
    paint.color = plant.color.withOpacity(0.7);
    paint.style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(-5, -plant.height * 0.6, 10, plant.height * 0.6),
      paint,
    );

    // Chapeau
    paint.color = plant.color;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(0, -plant.height * 0.6),
        width: plant.height * 0.8,
        height: plant.height * 0.5,
      ),
      pi,
      pi,
      true,
      paint,
    );

    // Points lumineux
    paint.color = Colors.white.withOpacity(0.6 + sin(plant.swayPhase) * 0.2);
    for (int i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset((i - 2) * 8.0, -plant.height * 0.7 + (i % 2) * 5),
        3,
        paint,
      );
    }
  }

  void _drawCrystalPlant(Canvas canvas, Paint paint, AlienPlant plant) {
    final sway = sin(plant.swayPhase) * 5;

    // Cristaux multiples
    for (int i = 0; i < 3; i++) {
      final h = plant.height * (0.6 + i * 0.2);
      final x = (i - 1) * 12.0 + sway * (i - 1) * 0.5;

      paint.color = plant.color.withOpacity(
        0.5 + sin(plant.swayPhase + i) * 0.2,
      );

      final path = Path();
      path.moveTo(x - 6, 0);
      path.lineTo(x, -h);
      path.lineTo(x + 6, 0);
      path.close();
      canvas.drawPath(path, paint);

      // Reflet
      paint.color = Colors.white.withOpacity(0.3);
      final highlightPath = Path();
      highlightPath.moveTo(x - 3, -5);
      highlightPath.lineTo(x - 1, -h * 0.7);
      highlightPath.lineTo(x + 1, -5);
      highlightPath.close();
      canvas.drawPath(highlightPath, paint);
    }
  }

  void _drawAlienFlower(Canvas canvas, Paint paint, AlienPlant plant) {
    final sway = sin(plant.swayPhase) * 10;

    // Tige
    paint.color = const Color(0xFF006400);
    paint.strokeWidth = 3;
    paint.style = PaintingStyle.stroke;

    final stemPath = Path();
    stemPath.moveTo(0, 0);
    stemPath.quadraticBezierTo(
      sway,
      -plant.height * 0.5,
      sway * 0.5,
      -plant.height,
    );
    canvas.drawPath(stemPath, paint);

    // Petales
    paint.style = PaintingStyle.fill;
    paint.color = plant.color;

    final flowerCenter = Offset(sway * 0.5, -plant.height);
    for (int i = 0; i < 6; i++) {
      final angle = i * (2 * pi / 6) + plant.swayPhase * 0.5;
      final petalPath = Path();
      petalPath.moveTo(flowerCenter.dx, flowerCenter.dy);
      petalPath.quadraticBezierTo(
        flowerCenter.dx + cos(angle) * 20,
        flowerCenter.dy + sin(angle) * 20 - 10,
        flowerCenter.dx + cos(angle) * 15,
        flowerCenter.dy + sin(angle) * 15,
      );
      canvas.drawPath(petalPath, paint);
    }

    // Centre lumineux
    paint.color = const Color(
      0xFFFFFF00,
    ).withOpacity(0.8 + sin(plant.swayPhase * 2) * 0.2);
    canvas.drawCircle(flowerCenter, 5, paint);
  }

  void _drawFloatingRock(Canvas canvas, FloatingRock rock) {
    final float = sin(rock.floatPhase) * rock.floatAmount;

    final paint = Paint()..color = rock.color;

    // Ombre
    paint.color = Colors.black.withOpacity(0.3);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(rock.position.x, rock.position.y + rock.radius + 20),
        width: rock.radius * 1.5,
        height: rock.radius * 0.3,
      ),
      paint,
    );

    // Rocher
    paint.color = rock.color;
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = i * (2 * pi / 6);
      final r = rock.radius * (0.7 + (i % 2) * 0.3);
      final x = rock.position.x + cos(angle) * r;
      final y = rock.position.y + float + sin(angle) * r * 0.6;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);

    // Lueur alien
    final glowPaint = Paint()
      ..color = const Color(0xFF32CD32).withOpacity(0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawCircle(
      Offset(rock.position.x, rock.position.y + float),
      rock.radius * 0.8,
      glowPaint,
    );
  }

  void _drawEnergyOrb(Canvas canvas, EnergyOrb orb) {
    final pulse = 0.7 + sin(orb.pulsePhase) * 0.3;

    // Lueur externe
    final glowPaint = Paint()
      ..color = orb.color.withOpacity(0.2 * pulse)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(
      Offset(orb.position.x, orb.position.y),
      orb.radius * 2,
      glowPaint,
    );

    // Orbe
    final paint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              Colors.white.withOpacity(0.9 * pulse),
              orb.color.withOpacity(0.7 * pulse),
              orb.color.withOpacity(0.3 * pulse),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(orb.position.x, orb.position.y),
              radius: orb.radius,
            ),
          );
    canvas.drawCircle(
      Offset(orb.position.x, orb.position.y),
      orb.radius * pulse,
      paint,
    );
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
      case LevelType.level11_underwater:
        gradientColors = [
          const Color(0xFF001428),
          const Color(0xFF003366),
          const Color(0xFF004080),
        ];
        break;
      case LevelType.level12_storm:
        gradientColors = [
          const Color(0xFF1A1A2E),
          const Color(0xFF2D3436),
          const Color(0xFF3D4852),
        ];
        break;
      case LevelType.level13_city:
        gradientColors = [
          const Color(0xFF0D0D1A),
          const Color(0xFF1A1A3E),
          const Color(0xFF2D2D5A),
        ];
        break;
      case LevelType.level14_aliens:
        gradientColors = [
          const Color(0xFF0A0015),
          const Color(0xFF150025),
          const Color(0xFF1A0A20),
        ];
        break;
      case LevelType.level15_horror:
        gradientColors = [
          const Color(0xFF0D0D15), // Noir bleuatre
          const Color(0xFF1A0A1A), // Violet sombre
          const Color(0xFF0A0A0A), // Presque noir
        ];
        break;
      case LevelType.level16_forest:
        gradientColors = [
          const Color(0xFF1A3020), // Vert foret sombre
          const Color(0xFF2D4A35),
          const Color(0xFF1A2818),
        ];
        break;
      case LevelType.level17_medieval:
        gradientColors = [
          const Color(0xFF1A1A30), // Bleu nuit medieval
          const Color(0xFF2D2D50),
          const Color(0xFF1A1A40),
        ];
        break;
      case LevelType.level18_dinosaurs:
        gradientColors = [
          const Color(0xFF2A1A0A), // Orange sombre volcanique
          const Color(0xFF3D2515),
          const Color(0xFF1A0A05),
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
        ..shader =
            LinearGradient(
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
    canvas.drawCircle(
      Offset(star.position.x, star.position.y),
      star.size,
      paint,
    );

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
      canvas.drawCircle(
        center + const Offset(5, 5),
        planet.radius,
        shadowPaint,
      );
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
      final craterPaint = Paint()
        ..color = Colors.grey.shade800.withOpacity(0.5);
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
          ..shader =
              LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  c.color.withOpacity(0.9 * shimmer),
                  c.color.withOpacity(0.5 * shimmer),
                  Colors.white.withOpacity(0.8 * shimmer),
                ],
              ).createShader(
                Rect.fromLTWH(
                  c.position.x - c.width / 2,
                  baseY,
                  c.width,
                  c.height,
                ),
              );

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
          ..shader =
              LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  c.color.withOpacity(0.9 * shimmer),
                  c.color.withOpacity(0.5 * shimmer),
                  Colors.white.withOpacity(0.8 * shimmer),
                ],
              ).createShader(
                Rect.fromLTWH(
                  c.position.x - c.width / 2,
                  tipY,
                  c.width,
                  c.height,
                ),
              );

        canvas.drawPath(path, paint);
      }

      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.5 * shimmer);
      final highlightPath = Path();

      if (c.isTop) {
        highlightPath.moveTo(c.position.x - c.width * 0.3, c.position.y);
        highlightPath.lineTo(
          c.position.x - c.width * 0.1,
          c.position.y + c.height * 0.6,
        );
        highlightPath.lineTo(c.position.x - c.width * 0.2, c.position.y);
      } else {
        highlightPath.moveTo(c.position.x - c.width * 0.3, c.position.y);
        highlightPath.lineTo(
          c.position.x - c.width * 0.1,
          c.position.y - c.height * 0.6,
        );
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
      ..shader =
          RadialGradient(
            colors: [
              Colors.white,
              Colors.white.withOpacity(0.8),
              const Color(0xFF00FFFF).withOpacity(0.5),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.x / 2, size.y / 2),
              radius: 100,
            ),
          );

    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 100, centerPaint);
  }

  // ============================================
  // RENDU NIVEAU HORREUR
  // ============================================
  void _drawHorrorScene(Canvas canvas) {
    // Lune sinistre
    _drawCreepyMoon(canvas);

    // Brouillard arriere
    _drawFog(canvas, 0.1);

    // Arbres morts
    for (final tree in deadTrees) {
      _drawDeadTree(canvas, tree);
    }

    // Tombes
    for (final grave in graves) {
      _drawGrave(canvas, grave);
    }

    // Citrouilles
    for (final pumpkin in pumpkins) {
      _drawPumpkin(canvas, pumpkin);
    }

    // Fantomes
    for (final ghost in ghosts) {
      _drawGhost(canvas, ghost);
    }

    // Chauves-souris
    for (final bat in bats) {
      _drawBat(canvas, bat);
    }

    // Gouttes de sang
    _drawBloodDrips(canvas);

    // Brouillard avant
    _drawFog(canvas, 0.15);

    // Effet de clignotement sinistre
    if (horrorFlicker > 0) {
      final flickerPaint = Paint()
        ..color = const Color(0xFF8B0000).withOpacity(horrorFlicker * 0.1);
      canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), flickerPaint);
    }
  }

  void _drawCreepyMoon(Canvas canvas) {
    final paint = Paint();
    final moonX = size.x * 0.8;
    final moonY = size.y * 0.15;

    // Halo
    paint.shader = RadialGradient(
      colors: [const Color(0xFFFFFFE0).withOpacity(0.2), Colors.transparent],
    ).createShader(Rect.fromCircle(center: Offset(moonX, moonY), radius: 100));
    canvas.drawCircle(Offset(moonX, moonY), 100, paint);

    // Lune
    paint.shader = null;
    paint.color = const Color(0xFFFFFFE0);
    canvas.drawCircle(Offset(moonX, moonY), 40, paint);

    // Crateres
    paint.color = const Color(0xFFD3D3D3).withOpacity(0.5);
    canvas.drawCircle(Offset(moonX - 10, moonY - 5), 8, paint);
    canvas.drawCircle(Offset(moonX + 12, moonY + 8), 6, paint);
    canvas.drawCircle(Offset(moonX - 5, moonY + 12), 5, paint);
  }

  void _drawFog(Canvas canvas, double opacity) {
    final paint = Paint();
    for (int i = 0; i < 5; i++) {
      final y = size.y * (0.5 + i * 0.1) + sin(fogPhase + i) * 20;
      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          const Color(0xFF808080).withOpacity(opacity),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, y - 40, size.x, 80));
      canvas.drawRect(Rect.fromLTWH(0, y - 40, size.x, 80), paint);
    }
  }

  void _drawDeadTree(Canvas canvas, DeadTree tree) {
    final paint = Paint()
      ..color = const Color(0xFF2F2F2F)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sway = sin(tree.swayPhase) * 3;

    // Tronc
    canvas.drawLine(
      Offset(tree.position.x, tree.position.y),
      Offset(tree.position.x + sway, tree.position.y - tree.height),
      paint,
    );

    // Branches tordues
    void drawBranch(
      double startX,
      double startY,
      double length,
      double angle,
      int depth,
    ) {
      if (depth <= 0) return;

      final endX = startX + cos(angle) * length;
      final endY = startY + sin(angle) * length;

      paint.strokeWidth = depth * 1.5;
      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);

      drawBranch(
        endX,
        endY,
        length * 0.6,
        angle - 0.5 + sin(tree.swayPhase) * 0.1,
        depth - 1,
      );
      drawBranch(
        endX,
        endY,
        length * 0.6,
        angle + 0.6 + sin(tree.swayPhase) * 0.1,
        depth - 1,
      );
    }

    for (int i = 0; i < tree.branches; i++) {
      final branchY = tree.position.y - tree.height * (0.4 + i * 0.15);
      final angle = (i % 2 == 0) ? -pi * 0.3 : -pi * 0.7;
      drawBranch(
        tree.position.x + sway * (1 - i * 0.1),
        branchY,
        tree.height * 0.25,
        angle,
        3,
      );
    }
  }

  void _drawGrave(Canvas canvas, GraveTombs grave) {
    final paint = Paint()..color = const Color(0xFF4A4A4A);

    switch (grave.type) {
      case 0: // Croix
        paint.strokeWidth = 8;
        paint.style = PaintingStyle.stroke;
        canvas.drawLine(
          Offset(grave.position.x, grave.position.y),
          Offset(grave.position.x, grave.position.y - grave.height),
          paint,
        );
        canvas.drawLine(
          Offset(
            grave.position.x - grave.width * 0.4,
            grave.position.y - grave.height * 0.7,
          ),
          Offset(
            grave.position.x + grave.width * 0.4,
            grave.position.y - grave.height * 0.7,
          ),
          paint,
        );
        break;
      case 1: // Pierre tombale
        paint.style = PaintingStyle.fill;
        final path = Path();
        path.moveTo(grave.position.x - grave.width / 2, grave.position.y);
        path.lineTo(
          grave.position.x - grave.width / 2,
          grave.position.y - grave.height * 0.7,
        );
        path.quadraticBezierTo(
          grave.position.x,
          grave.position.y - grave.height,
          grave.position.x + grave.width / 2,
          grave.position.y - grave.height * 0.7,
        );
        path.lineTo(grave.position.x + grave.width / 2, grave.position.y);
        path.close();
        canvas.drawPath(path, paint);
        break;
      case 2: // Mausolee
        paint.style = PaintingStyle.fill;
        canvas.drawRect(
          Rect.fromLTWH(
            grave.position.x - grave.width / 2,
            grave.position.y - grave.height,
            grave.width,
            grave.height,
          ),
          paint,
        );
        // Toit
        final roofPath = Path();
        roofPath.moveTo(
          grave.position.x - grave.width * 0.6,
          grave.position.y - grave.height,
        );
        roofPath.lineTo(
          grave.position.x,
          grave.position.y - grave.height * 1.3,
        );
        roofPath.lineTo(
          grave.position.x + grave.width * 0.6,
          grave.position.y - grave.height,
        );
        roofPath.close();
        paint.color = const Color(0xFF3A3A3A);
        canvas.drawPath(roofPath, paint);
        break;
    }

    // Main qui sort
    if (grave.hasHand) {
      final handProgress = (sin(grave.handPhase) + 1) / 2 * 0.5 + 0.3;
      paint.color = const Color(0xFF8B7355);
      paint.style = PaintingStyle.fill;

      final handX = grave.position.x + grave.width * 0.3;
      final handY = grave.position.y - handProgress * 30;

      // Bras
      canvas.drawRect(Rect.fromLTWH(handX - 3, handY, 6, 20), paint);

      // Doigts
      for (int i = 0; i < 4; i++) {
        canvas.drawRect(
          Rect.fromLTWH(handX - 5 + i * 3, handY - 8, 2, 10),
          paint,
        );
      }
    }
  }

  void _drawPumpkin(Canvas canvas, Pumpkin pumpkin) {
    final paint = Paint();

    // Corps de la citrouille
    paint.color = const Color(0xFFFF6600);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(
          pumpkin.position.x,
          pumpkin.position.y - pumpkin.size / 2,
        ),
        width: pumpkin.size,
        height: pumpkin.size * 0.8,
      ),
      paint,
    );

    // Tige
    paint.color = const Color(0xFF228B22);
    canvas.drawRect(
      Rect.fromLTWH(
        pumpkin.position.x - 3,
        pumpkin.position.y - pumpkin.size - 8,
        6,
        10,
      ),
      paint,
    );

    // Visage lumineux
    if (pumpkin.isLit) {
      final glowIntensity = 0.6 + sin(pumpkin.glowPhase) * 0.3;
      paint.color = const Color(0xFFFFD700).withOpacity(glowIntensity);

      // Yeux triangulaires
      final eyeY = pumpkin.position.y - pumpkin.size * 0.6;
      for (int side = -1; side <= 1; side += 2) {
        final eyePath = Path();
        final eyeX = pumpkin.position.x + side * pumpkin.size * 0.2;
        eyePath.moveTo(eyeX, eyeY);
        eyePath.lineTo(eyeX - 4, eyeY + 8);
        eyePath.lineTo(eyeX + 4, eyeY + 8);
        eyePath.close();
        canvas.drawPath(eyePath, paint);
      }

      // Bouche
      final mouthPath = Path();
      mouthPath.moveTo(
        pumpkin.position.x - pumpkin.size * 0.3,
        pumpkin.position.y - pumpkin.size * 0.3,
      );
      for (int i = 0; i < 5; i++) {
        final x =
            pumpkin.position.x - pumpkin.size * 0.3 + i * pumpkin.size * 0.15;
        final y =
            pumpkin.position.y - pumpkin.size * 0.3 + (i % 2 == 0 ? 0 : 8);
        mouthPath.lineTo(x, y);
      }
      canvas.drawPath(
        mouthPath,
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );

      // Lueur
      final glowPaint = Paint()
        ..color = const Color(0xFFFFD700).withOpacity(glowIntensity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
      canvas.drawCircle(
        Offset(pumpkin.position.x, pumpkin.position.y - pumpkin.size / 2),
        pumpkin.size,
        glowPaint,
      );
    }
  }

  void _drawGhost(Canvas canvas, Ghost ghost) {
    final paint = Paint();
    final float = sin(ghost.floatPhase) * 10;

    switch (ghost.type) {
      case 0: // Fantome classique
        paint.color = Colors.white.withOpacity(ghost.opacity);

        final path = Path();
        path.moveTo(
          ghost.position.x - ghost.size / 2,
          ghost.position.y + float + ghost.size * 0.8,
        );
        path.quadraticBezierTo(
          ghost.position.x - ghost.size / 2,
          ghost.position.y + float - ghost.size * 0.3,
          ghost.position.x,
          ghost.position.y + float - ghost.size * 0.5,
        );
        path.quadraticBezierTo(
          ghost.position.x + ghost.size / 2,
          ghost.position.y + float - ghost.size * 0.3,
          ghost.position.x + ghost.size / 2,
          ghost.position.y + float + ghost.size * 0.8,
        );

        // Bas ondule
        for (int i = 0; i < 4; i++) {
          final x = ghost.position.x + ghost.size / 2 - i * ghost.size / 4;
          path.quadraticBezierTo(
            x - ghost.size / 8,
            ghost.position.y + float + ghost.size * (i % 2 == 0 ? 0.9 : 0.6),
            x - ghost.size / 4,
            ghost.position.y + float + ghost.size * 0.8,
          );
        }
        path.close();
        canvas.drawPath(path, paint);

        // Yeux
        paint.color = Colors.black.withOpacity(ghost.opacity);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(
              ghost.position.x - ghost.size * 0.15,
              ghost.position.y + float,
            ),
            width: ghost.size * 0.15,
            height: ghost.size * 0.2,
          ),
          paint,
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(
              ghost.position.x + ghost.size * 0.15,
              ghost.position.y + float,
            ),
            width: ghost.size * 0.15,
            height: ghost.size * 0.2,
          ),
          paint,
        );
        break;

      case 1: // Esprit (plus etheree)
        paint.shader =
            RadialGradient(
              colors: [
                const Color(0xFF87CEEB).withOpacity(ghost.opacity * 0.8),
                const Color(0xFF87CEEB).withOpacity(ghost.opacity * 0.3),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(ghost.position.x, ghost.position.y + float),
                radius: ghost.size,
              ),
            );
        canvas.drawCircle(
          Offset(ghost.position.x, ghost.position.y + float),
          ghost.size,
          paint,
        );
        break;

      case 2: // Ombre
        paint.color = Colors.black.withOpacity(ghost.opacity * 0.7);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(ghost.position.x, ghost.position.y + float),
            width: ghost.size,
            height: ghost.size * 1.5,
          ),
          paint,
        );
        // Yeux rouges
        paint.color = const Color(0xFFFF0000).withOpacity(ghost.opacity);
        canvas.drawCircle(
          Offset(
            ghost.position.x - ghost.size * 0.2,
            ghost.position.y + float - ghost.size * 0.2,
          ),
          3,
          paint,
        );
        canvas.drawCircle(
          Offset(
            ghost.position.x + ghost.size * 0.2,
            ghost.position.y + float - ghost.size * 0.2,
          ),
          3,
          paint,
        );
        break;
    }
  }

  void _drawBat(Canvas canvas, Bat bat) {
    final paint = Paint()..color = const Color(0xFF1A1A1A);
    final wingAngle = sin(bat.wingPhase) * 0.5;

    canvas.save();
    canvas.translate(bat.position.x, bat.position.y);

    // Corps
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: bat.size * 0.4,
        height: bat.size * 0.6,
      ),
      paint,
    );

    // Ailes
    for (int side = -1; side <= 1; side += 2) {
      canvas.save();
      canvas.rotate(side * wingAngle);

      final wingPath = Path();
      wingPath.moveTo(0, 0);
      wingPath.quadraticBezierTo(
        side * bat.size * 0.5,
        -bat.size * 0.3,
        side * bat.size,
        0,
      );
      wingPath.quadraticBezierTo(
        side * bat.size * 0.7,
        bat.size * 0.2,
        side * bat.size * 0.5,
        bat.size * 0.1,
      );
      wingPath.quadraticBezierTo(side * bat.size * 0.3, bat.size * 0.15, 0, 0);
      canvas.drawPath(wingPath, paint);

      canvas.restore();
    }

    // Oreilles
    for (int side = -1; side <= 1; side += 2) {
      final earPath = Path();
      earPath.moveTo(side * bat.size * 0.1, -bat.size * 0.25);
      earPath.lineTo(side * bat.size * 0.15, -bat.size * 0.45);
      earPath.lineTo(side * bat.size * 0.05, -bat.size * 0.3);
      earPath.close();
      canvas.drawPath(earPath, paint);
    }

    // Yeux
    paint.color = const Color(0xFFFF0000);
    canvas.drawCircle(Offset(-bat.size * 0.08, -bat.size * 0.1), 2, paint);
    canvas.drawCircle(Offset(bat.size * 0.08, -bat.size * 0.1), 2, paint);

    canvas.restore();
  }

  void _drawBloodDrips(Canvas canvas) {
    final paint = Paint()..color = const Color(0xFF8B0000);

    for (final drip in bloodDrips) {
      // Goutte
      final path = Path();
      path.moveTo(drip.position.x, drip.position.y);
      path.quadraticBezierTo(
        drip.position.x - 3,
        drip.position.y + drip.length * 0.7,
        drip.position.x,
        drip.position.y + drip.length,
      );
      path.quadraticBezierTo(
        drip.position.x + 3,
        drip.position.y + drip.length * 0.7,
        drip.position.x,
        drip.position.y,
      );
      canvas.drawPath(path, paint);
    }
  }

  // ============================================
  // RENDU NIVEAU FORET
  // ============================================
  void _drawForestScene(Canvas canvas) {
    // Rayons de soleil
    _drawSunRays(canvas);

    // Arbres par parallax
    final sortedTrees = List<ForestTree>.from(forestTrees)
      ..sort((a, b) => a.parallaxSpeed.compareTo(b.parallaxSpeed));

    for (final tree in sortedTrees) {
      _drawForestTree(canvas, tree);
    }

    // Champignons
    for (final mushroom in mushrooms) {
      _drawMushroom(canvas, mushroom);
    }

    // Fleurs
    for (final flower in flowers) {
      _drawFlower(canvas, flower);
    }

    // Animaux
    for (final animal in forestAnimals) {
      _drawForestAnimal(canvas, animal);
    }

    // Feuilles qui tombent
    for (final leaf in fallingLeaves) {
      _drawFallingLeaf(canvas, leaf);
    }

    // Lucioles
    for (final firefly in fireflies) {
      _drawFirefly(canvas, firefly);
    }
  }

  void _drawSunRays(Canvas canvas) {
    final paint = Paint();

    for (int i = 0; i < 6; i++) {
      final startX =
          size.x * (0.1 + i * 0.15) + sin(sunRayPhase + i * 0.5) * 20;
      final rayWidth = 20 + sin(sunRayPhase + i) * 10;

      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFFFD700).withOpacity(0.15),
          const Color(0xFFFFD700).withOpacity(0.05),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(startX, 0, rayWidth, size.y * 0.7));

      final path = Path();
      path.moveTo(startX, 0);
      path.lineTo(startX + rayWidth, 0);
      path.lineTo(startX + rayWidth + 30, size.y * 0.7);
      path.lineTo(startX - 20, size.y * 0.7);
      path.close();

      canvas.drawPath(path, paint);
    }
  }

  void _drawForestTree(Canvas canvas, ForestTree tree) {
    final paint = Paint();
    final sway = sin(tree.swayPhase) * 3;

    switch (tree.type) {
      case 0: // Chene
        // Tronc
        paint.color = tree.trunkColor;
        canvas.drawRect(
          Rect.fromLTWH(
            tree.position.x - tree.width * 0.15,
            tree.position.y - tree.height * 0.4,
            tree.width * 0.3,
            tree.height * 0.4,
          ),
          paint,
        );

        // Feuillage (plusieurs cercles)
        paint.color = tree.leafColor;
        canvas.drawCircle(
          Offset(tree.position.x + sway, tree.position.y - tree.height * 0.6),
          tree.width * 0.5,
          paint,
        );
        canvas.drawCircle(
          Offset(
            tree.position.x - tree.width * 0.25 + sway,
            tree.position.y - tree.height * 0.5,
          ),
          tree.width * 0.4,
          paint,
        );
        canvas.drawCircle(
          Offset(
            tree.position.x + tree.width * 0.25 + sway,
            tree.position.y - tree.height * 0.5,
          ),
          tree.width * 0.4,
          paint,
        );
        break;

      case 1: // Sapin
        // Tronc
        paint.color = tree.trunkColor;
        canvas.drawRect(
          Rect.fromLTWH(
            tree.position.x - tree.width * 0.1,
            tree.position.y - tree.height * 0.15,
            tree.width * 0.2,
            tree.height * 0.15,
          ),
          paint,
        );

        // Feuillage triangulaire
        paint.color = tree.leafColor;
        for (int i = 0; i < 3; i++) {
          final layerY = tree.position.y - tree.height * (0.2 + i * 0.25);
          final layerWidth = tree.width * (1 - i * 0.25);

          final path = Path();
          path.moveTo(
            tree.position.x + sway * (1 + i * 0.2),
            layerY - tree.height * 0.3,
          );
          path.lineTo(
            tree.position.x - layerWidth / 2 + sway * (1 + i * 0.2),
            layerY,
          );
          path.lineTo(
            tree.position.x + layerWidth / 2 + sway * (1 + i * 0.2),
            layerY,
          );
          path.close();
          canvas.drawPath(path, paint);
        }
        break;

      case 2: // Bouleau
        // Tronc blanc avec marques
        paint.color = const Color(0xFFF5F5DC);
        canvas.drawRect(
          Rect.fromLTWH(
            tree.position.x - tree.width * 0.08,
            tree.position.y - tree.height * 0.6,
            tree.width * 0.16,
            tree.height * 0.6,
          ),
          paint,
        );

        // Marques noires
        paint.color = const Color(0xFF2F2F2F);
        for (int i = 0; i < 5; i++) {
          canvas.drawRect(
            Rect.fromLTWH(
              tree.position.x - tree.width * 0.06,
              tree.position.y - tree.height * (0.1 + i * 0.1),
              tree.width * 0.12,
              3,
            ),
            paint,
          );
        }

        // Feuillage
        paint.color = tree.leafColor;
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(
              tree.position.x + sway,
              tree.position.y - tree.height * 0.75,
            ),
            width: tree.width * 0.8,
            height: tree.height * 0.4,
          ),
          paint,
        );
        break;
    }
  }

  void _drawMushroom(Canvas canvas, Mushroom mushroom) {
    final paint = Paint();

    // Lueur si phosphorescent
    if (mushroom.isGlowing) {
      final glowIntensity = 0.5 + sin(mushroom.glowPhase) * 0.3;
      final glowPaint = Paint()
        ..color = mushroom.capColor.withOpacity(glowIntensity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      canvas.drawCircle(
        Offset(mushroom.position.x, mushroom.position.y - mushroom.size * 0.5),
        mushroom.size * 1.5,
        glowPaint,
      );
    }

    // Tige
    paint.color = const Color(0xFFFFFAF0);
    canvas.drawRect(
      Rect.fromLTWH(
        mushroom.position.x - mushroom.size * 0.15,
        mushroom.position.y - mushroom.size * 0.6,
        mushroom.size * 0.3,
        mushroom.size * 0.6,
      ),
      paint,
    );

    // Chapeau
    paint.color = mushroom.capColor;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(
          mushroom.position.x,
          mushroom.position.y - mushroom.size * 0.6,
        ),
        width: mushroom.size,
        height: mushroom.size * 0.7,
      ),
      pi,
      pi,
      true,
      paint,
    );

    // Points blancs
    paint.color = Colors.white.withOpacity(0.8);
    for (int i = 0; i < 4; i++) {
      final angle = pi + i * pi / 4;
      final dist = mushroom.size * 0.25;
      canvas.drawCircle(
        Offset(
          mushroom.position.x + cos(angle) * dist,
          mushroom.position.y - mushroom.size * 0.7 + sin(angle) * dist * 0.5,
        ),
        2,
        paint,
      );
    }
  }

  void _drawFlower(Canvas canvas, Flower flower) {
    final paint = Paint();
    final sway = sin(flower.swayPhase) * 3;

    // Tige
    paint.color = const Color(0xFF228B22);
    paint.strokeWidth = 2;
    paint.style = PaintingStyle.stroke;

    final stemPath = Path();
    stemPath.moveTo(flower.position.x, flower.position.y);
    stemPath.quadraticBezierTo(
      flower.position.x + sway,
      flower.position.y - flower.size * 1.5,
      flower.position.x + sway * 0.5,
      flower.position.y - flower.size * 3,
    );
    canvas.drawPath(stemPath, paint);

    // Petales
    paint.style = PaintingStyle.fill;
    paint.color = flower.petalColor;

    final flowerCenter = Offset(
      flower.position.x + sway * 0.5,
      flower.position.y - flower.size * 3,
    );
    for (int i = 0; i < 5; i++) {
      final angle = i * (2 * pi / 5) + flower.swayPhase * 0.1;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(
            flowerCenter.dx + cos(angle) * flower.size * 0.5,
            flowerCenter.dy + sin(angle) * flower.size * 0.5,
          ),
          width: flower.size * 0.6,
          height: flower.size * 0.4,
        ),
        paint,
      );
    }

    // Centre
    paint.color = const Color(0xFFFFD700);
    canvas.drawCircle(flowerCenter, flower.size * 0.3, paint);
  }

  void _drawForestAnimal(Canvas canvas, ForestAnimal animal) {
    final paint = Paint();

    canvas.save();
    canvas.translate(animal.position.x, animal.position.y);
    if (!animal.facingLeft) {
      canvas.scale(-1, 1);
    }

    switch (animal.type) {
      case 0: // Lapin
        paint.color = const Color(0xFFD2B48C);
        // Corps
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset.zero,
            width: animal.size,
            height: animal.size * 0.6,
          ),
          paint,
        );
        // Tete
        canvas.drawCircle(
          Offset(-animal.size * 0.4, -animal.size * 0.1),
          animal.size * 0.3,
          paint,
        );
        // Oreilles
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(-animal.size * 0.5, -animal.size * 0.5),
            width: animal.size * 0.15,
            height: animal.size * 0.4,
          ),
          paint,
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(-animal.size * 0.35, -animal.size * 0.5),
            width: animal.size * 0.15,
            height: animal.size * 0.4,
          ),
          paint,
        );
        // Queue
        paint.color = Colors.white;
        canvas.drawCircle(
          Offset(animal.size * 0.45, 0),
          animal.size * 0.12,
          paint,
        );
        break;

      case 1: // Cerf
        paint.color = const Color(0xFF8B4513);
        // Corps
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset.zero,
            width: animal.size * 1.2,
            height: animal.size * 0.5,
          ),
          paint,
        );
        // Cou et tete
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(-animal.size * 0.5, -animal.size * 0.3),
            width: animal.size * 0.25,
            height: animal.size * 0.5,
          ),
          paint,
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(-animal.size * 0.7, -animal.size * 0.5),
            width: animal.size * 0.3,
            height: animal.size * 0.2,
          ),
          paint,
        );
        // Bois
        paint.color = const Color(0xFF654321);
        paint.strokeWidth = 2;
        paint.style = PaintingStyle.stroke;
        canvas.drawLine(
          Offset(-animal.size * 0.65, -animal.size * 0.55),
          Offset(-animal.size * 0.5, -animal.size * 0.9),
          paint,
        );
        canvas.drawLine(
          Offset(-animal.size * 0.55, -animal.size * 0.75),
          Offset(-animal.size * 0.4, -animal.size * 0.85),
          paint,
        );
        break;

      case 2: // Renard
        paint.color = const Color(0xFFFF6600);
        paint.style = PaintingStyle.fill;
        // Corps
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset.zero,
            width: animal.size,
            height: animal.size * 0.4,
          ),
          paint,
        );
        // Tete
        final headPath = Path();
        headPath.moveTo(-animal.size * 0.3, -animal.size * 0.1);
        headPath.lineTo(-animal.size * 0.7, 0);
        headPath.lineTo(-animal.size * 0.3, animal.size * 0.1);
        headPath.close();
        canvas.drawPath(headPath, paint);
        // Queue touffue
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(animal.size * 0.5, -animal.size * 0.1),
            width: animal.size * 0.5,
            height: animal.size * 0.25,
          ),
          paint,
        );
        // Bout de queue blanc
        paint.color = Colors.white;
        canvas.drawCircle(
          Offset(animal.size * 0.7, -animal.size * 0.1),
          animal.size * 0.08,
          paint,
        );
        break;

      case 3: // Hibou
        paint.color = const Color(0xFF8B4513);
        // Corps
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset.zero,
            width: animal.size * 0.6,
            height: animal.size,
          ),
          paint,
        );
        // Yeux
        paint.color = const Color(0xFFFFD700);
        canvas.drawCircle(
          Offset(-animal.size * 0.12, -animal.size * 0.25),
          animal.size * 0.15,
          paint,
        );
        canvas.drawCircle(
          Offset(animal.size * 0.12, -animal.size * 0.25),
          animal.size * 0.15,
          paint,
        );
        paint.color = Colors.black;
        canvas.drawCircle(
          Offset(-animal.size * 0.12, -animal.size * 0.25),
          animal.size * 0.08,
          paint,
        );
        canvas.drawCircle(
          Offset(animal.size * 0.12, -animal.size * 0.25),
          animal.size * 0.08,
          paint,
        );
        // Bec
        paint.color = const Color(0xFFFFD700);
        final beakPath = Path();
        beakPath.moveTo(0, -animal.size * 0.15);
        beakPath.lineTo(-animal.size * 0.05, -animal.size * 0.05);
        beakPath.lineTo(animal.size * 0.05, -animal.size * 0.05);
        beakPath.close();
        canvas.drawPath(beakPath, paint);
        break;
    }

    canvas.restore();
  }

  void _drawFallingLeaf(Canvas canvas, FallingLeaf leaf) {
    canvas.save();
    canvas.translate(leaf.position.x, leaf.position.y);
    canvas.rotate(leaf.rotation);

    final paint = Paint()..color = leaf.color;

    final path = Path();
    path.moveTo(0, -leaf.size);
    path.quadraticBezierTo(leaf.size, 0, 0, leaf.size);
    path.quadraticBezierTo(-leaf.size, 0, 0, -leaf.size);
    canvas.drawPath(path, paint);

    // Nervure
    paint.color = leaf.color.withOpacity(0.5);
    paint.strokeWidth = 1;
    paint.style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(0, -leaf.size * 0.8),
      Offset(0, leaf.size * 0.8),
      paint,
    );

    canvas.restore();
  }

  void _drawFirefly(Canvas canvas, Firefly firefly) {
    final glowIntensity =
        0.3 + sin(firefly.glowPhase) * 0.5 * firefly.brightness;

    if (glowIntensity > 0.2) {
      // Lueur
      final glowPaint = Paint()
        ..color = const Color(0xFFFFFF00).withOpacity(glowIntensity * 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(
        Offset(firefly.position.x, firefly.position.y),
        10,
        glowPaint,
      );

      // Point central
      final paint = Paint()
        ..color = const Color(0xFFFFFF00).withOpacity(glowIntensity);
      canvas.drawCircle(
        Offset(firefly.position.x, firefly.position.y),
        2,
        paint,
      );
    }
  }

  // ============================================
  // RENDU NIVEAU MEDIEVAL
  // ============================================
  void _drawMedievalScene(Canvas canvas) {
    // Etoiles
    _drawStarsLayer0(canvas);

    // Chateaux
    for (final castle in castles) {
      _drawCastle(canvas, castle);
    }

    // Dragons
    for (final dragon in dragons) {
      _drawDragon(canvas, dragon);
    }

    // Drapeaux
    for (final flag in medievalFlags) {
      _drawMedievalFlag(canvas, flag);
    }

    // Fleches
    for (final arrow in arrows) {
      _drawArrow(canvas, arrow);
    }

    // Chevaliers
    for (final knight in knights) {
      _drawKnight(canvas, knight);
    }

    // Particules de feu
    for (final particle in fireParticles) {
      _drawFireParticle(canvas, particle);
    }
  }

  void _drawCastle(Canvas canvas, Castle castle) {
    final paint = Paint()..color = castle.stoneColor;

    // Mur principal
    canvas.drawRect(
      Rect.fromLTWH(
        castle.position.x,
        castle.position.y,
        castle.width,
        castle.height,
      ),
      paint,
    );

    // Tours
    final towerWidth = castle.width / (castle.towers * 2 + 1);
    for (int i = 0; i < castle.towers; i++) {
      final towerX = castle.position.x + (i * 2 + 0.5) * towerWidth;

      // Corps de la tour
      canvas.drawRect(
        Rect.fromLTWH(
          towerX,
          castle.position.y - castle.height * 0.3,
          towerWidth,
          castle.height * 0.3,
        ),
        paint,
      );

      // Creneaux
      paint.color = castle.stoneColor;
      for (int j = 0; j < 3; j++) {
        canvas.drawRect(
          Rect.fromLTWH(
            towerX + j * towerWidth / 3,
            castle.position.y - castle.height * 0.35,
            towerWidth / 4,
            castle.height * 0.05,
          ),
          paint,
        );
      }

      // Toit conique
      paint.color = const Color(0xFF8B0000);
      final roofPath = Path();
      roofPath.moveTo(
        towerX + towerWidth / 2,
        castle.position.y - castle.height * 0.5,
      );
      roofPath.lineTo(
        towerX - towerWidth * 0.1,
        castle.position.y - castle.height * 0.3,
      );
      roofPath.lineTo(
        towerX + towerWidth * 1.1,
        castle.position.y - castle.height * 0.3,
      );
      roofPath.close();
      canvas.drawPath(roofPath, paint);
    }

    // Porte
    paint.color = const Color(0xFF4A3728);
    canvas.drawRect(
      Rect.fromLTWH(
        castle.position.x + castle.width * 0.4,
        castle.position.y + castle.height * 0.5,
        castle.width * 0.2,
        castle.height * 0.5,
      ),
      paint,
    );

    // Fenetres
    paint.color = const Color(0xFFFFD700).withOpacity(0.6);
    for (int row = 0; row < 2; row++) {
      for (int col = 0; col < 4; col++) {
        if (col == 1 || col == 2) continue; // Pas au niveau de la porte
        canvas.drawRect(
          Rect.fromLTWH(
            castle.position.x + castle.width * (0.1 + col * 0.22),
            castle.position.y + castle.height * (0.2 + row * 0.25),
            castle.width * 0.08,
            castle.height * 0.12,
          ),
          paint,
        );
      }
    }

    // Banniere
    if (castle.hasBanner) {
      paint.color = castle.bannerColor;
      final bannerPath = Path();
      final bannerX = castle.position.x + castle.width / 2;
      final bannerY = castle.position.y - castle.height * 0.6;
      bannerPath.moveTo(bannerX, bannerY);
      bannerPath.lineTo(bannerX + 30 + sin(battlePhase) * 5, bannerY + 20);
      bannerPath.lineTo(bannerX + 25 + sin(battlePhase) * 5, bannerY + 40);
      bannerPath.lineTo(bannerX, bannerY + 35);
      bannerPath.close();
      canvas.drawPath(bannerPath, paint);

      // Mat
      paint.color = const Color(0xFF8B4513);
      paint.strokeWidth = 3;
      paint.style = PaintingStyle.stroke;
      canvas.drawLine(
        Offset(bannerX, bannerY - 10),
        Offset(bannerX, bannerY + 40),
        paint,
      );
      paint.style = PaintingStyle.fill;
    }
  }

  void _drawDragon(Canvas canvas, Dragon dragon) {
    final paint = Paint();
    final float = sin(dragon.floatPhase) * 10;
    final wingAngle = sin(dragon.wingPhase) * 0.4;

    canvas.save();
    canvas.translate(dragon.position.x, dragon.position.y + float);

    // Souffle de feu
    if (dragon.isBreathingFire) {
      final fireIntensity = 0.5 + sin(dragon.firePhase * 3) * 0.3;

      paint.shader =
          LinearGradient(
            colors: [
              const Color(0xFFFFD700).withOpacity(fireIntensity),
              const Color(0xFFFF4500).withOpacity(fireIntensity * 0.8),
              const Color(0xFFFF0000).withOpacity(fireIntensity * 0.5),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromLTWH(
              -dragon.size * 2,
              -dragon.size * 0.3,
              dragon.size * 1.5,
              dragon.size * 0.6,
            ),
          );

      final firePath = Path();
      firePath.moveTo(-dragon.size * 0.5, 0);
      firePath.quadraticBezierTo(
        -dragon.size,
        -dragon.size * 0.2 + sin(dragon.firePhase * 5) * 10,
        -dragon.size * 2,
        sin(dragon.firePhase * 3) * dragon.size * 0.2,
      );
      firePath.quadraticBezierTo(
        -dragon.size,
        dragon.size * 0.2 + sin(dragon.firePhase * 5) * 10,
        -dragon.size * 0.5,
        0,
      );
      canvas.drawPath(firePath, paint);
      paint.shader = null;
    }

    // Ailes
    paint.color = dragon.bodyColor.withOpacity(0.8);
    for (int side = -1; side <= 1; side += 2) {
      canvas.save();
      canvas.rotate(side * wingAngle);

      final wingPath = Path();
      wingPath.moveTo(0, -dragon.size * 0.1 * side);
      wingPath.quadraticBezierTo(
        dragon.size * 0.3,
        -dragon.size * 0.6 * side,
        dragon.size * 0.8,
        -dragon.size * 0.4 * side,
      );
      wingPath.lineTo(dragon.size * 0.6, -dragon.size * 0.2 * side);
      wingPath.lineTo(dragon.size * 0.4, -dragon.size * 0.3 * side);
      wingPath.lineTo(dragon.size * 0.2, -dragon.size * 0.15 * side);
      wingPath.close();
      canvas.drawPath(wingPath, paint);

      canvas.restore();
    }

    // Corps
    paint.color = dragon.bodyColor;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: dragon.size * 0.8,
        height: dragon.size * 0.4,
      ),
      paint,
    );

    // Cou et tete
    final neckPath = Path();
    neckPath.moveTo(-dragon.size * 0.3, 0);
    neckPath.quadraticBezierTo(
      -dragon.size * 0.5,
      -dragon.size * 0.1,
      -dragon.size * 0.6,
      -dragon.size * 0.05,
    );
    neckPath.quadraticBezierTo(
      -dragon.size * 0.5,
      dragon.size * 0.05,
      -dragon.size * 0.3,
      0,
    );
    canvas.drawPath(neckPath, paint);

    // Tete
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-dragon.size * 0.65, -dragon.size * 0.05),
        width: dragon.size * 0.25,
        height: dragon.size * 0.15,
      ),
      paint,
    );

    // Oeil
    paint.color = const Color(0xFFFFD700);
    canvas.drawCircle(
      Offset(-dragon.size * 0.6, -dragon.size * 0.08),
      4,
      paint,
    );
    paint.color = Colors.black;
    canvas.drawCircle(
      Offset(-dragon.size * 0.6, -dragon.size * 0.08),
      2,
      paint,
    );

    // Queue
    paint.color = dragon.bodyColor;
    final tailPath = Path();
    tailPath.moveTo(dragon.size * 0.35, 0);
    tailPath.quadraticBezierTo(
      dragon.size * 0.6,
      dragon.size * 0.1,
      dragon.size * 0.8,
      dragon.size * 0.05,
    );
    tailPath.lineTo(dragon.size * 0.9, 0);
    tailPath.quadraticBezierTo(
      dragon.size * 0.6,
      -dragon.size * 0.05,
      dragon.size * 0.35,
      0,
    );
    canvas.drawPath(tailPath, paint);

    // Pointe de la queue
    final spikePath = Path();
    spikePath.moveTo(dragon.size * 0.85, 0);
    spikePath.lineTo(dragon.size, -dragon.size * 0.1);
    spikePath.lineTo(dragon.size * 0.95, 0);
    spikePath.lineTo(dragon.size, dragon.size * 0.1);
    spikePath.close();
    canvas.drawPath(spikePath, paint);

    canvas.restore();
  }

  void _drawMedievalFlag(Canvas canvas, MedievalFlag flag) {
    final paint = Paint();
    final wave = sin(flag.wavePhase) * 5;

    // Mat
    paint.color = const Color(0xFF8B4513);
    paint.strokeWidth = 3;
    canvas.drawLine(
      Offset(flag.position.x, flag.position.y),
      Offset(flag.position.x, flag.position.y - flag.height),
      paint,
    );

    // Drapeau
    paint.color = flag.color;
    paint.style = PaintingStyle.fill;
    final flagPath = Path();
    flagPath.moveTo(flag.position.x, flag.position.y - flag.height);
    flagPath.quadraticBezierTo(
      flag.position.x + 15 + wave,
      flag.position.y - flag.height + 10,
      flag.position.x + 25 + wave * 1.5,
      flag.position.y - flag.height + 5,
    );
    flagPath.quadraticBezierTo(
      flag.position.x + 15 + wave,
      flag.position.y - flag.height + 20,
      flag.position.x + 25 + wave * 1.5,
      flag.position.y - flag.height + 25,
    );
    flagPath.lineTo(flag.position.x, flag.position.y - flag.height + 25);
    flagPath.close();
    canvas.drawPath(flagPath, paint);
  }

  void _drawKnight(Canvas canvas, Knight knight) {
    final paint = Paint();
    final walkBob = sin(knight.walkPhase) * 2;

    canvas.save();
    canvas.translate(knight.position.x, knight.position.y + walkBob);
    if (!knight.facingLeft) {
      canvas.scale(-1, 1);
    }

    // Corps (armure)
    paint.color = knight.armorColor;
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset.zero,
        width: knight.size * 0.5,
        height: knight.size * 0.6,
      ),
      paint,
    );

    // Tete (casque)
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(0, -knight.size * 0.45),
        width: knight.size * 0.35,
        height: knight.size * 0.4,
      ),
      paint,
    );

    // Visiere
    paint.color = const Color(0xFF2F2F2F);
    canvas.drawRect(
      Rect.fromLTWH(
        -knight.size * 0.12,
        -knight.size * 0.5,
        knight.size * 0.24,
        knight.size * 0.1,
      ),
      paint,
    );

    // Bouclier
    paint.color = const Color(0xFF8B0000);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-knight.size * 0.35, 0),
        width: knight.size * 0.25,
        height: knight.size * 0.4,
      ),
      paint,
    );

    // Epee
    paint.color = const Color(0xFFC0C0C0);
    paint.strokeWidth = 2;
    canvas.drawLine(
      Offset(knight.size * 0.25, -knight.size * 0.2),
      Offset(knight.size * 0.5, -knight.size * 0.5),
      paint,
    );
    // Garde
    canvas.drawLine(
      Offset(knight.size * 0.2, -knight.size * 0.25),
      Offset(knight.size * 0.35, -knight.size * 0.15),
      paint,
    );

    // Jambes
    paint.color = knight.armorColor;
    final legOffset = sin(knight.walkPhase) * knight.size * 0.1;
    canvas.drawRect(
      Rect.fromLTWH(
        -knight.size * 0.15,
        knight.size * 0.3,
        knight.size * 0.12,
        knight.size * 0.3 + legOffset,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        knight.size * 0.03,
        knight.size * 0.3,
        knight.size * 0.12,
        knight.size * 0.3 - legOffset,
      ),
      paint,
    );

    canvas.restore();
  }

  void _drawArrow(Canvas canvas, Arrow arrow) {
    final paint = Paint()
      ..color = const Color(0xFF8B4513)
      ..strokeWidth = 2;

    canvas.save();
    canvas.translate(arrow.position.x, arrow.position.y);
    canvas.rotate(arrow.angle);

    // Corps de la fleche
    canvas.drawLine(Offset.zero, const Offset(25, 0), paint);

    // Pointe
    paint.color = const Color(0xFFC0C0C0);
    final tipPath = Path();
    tipPath.moveTo(25, 0);
    tipPath.lineTo(20, -3);
    tipPath.lineTo(20, 3);
    tipPath.close();
    canvas.drawPath(tipPath, paint);

    // Plumes
    paint.color = const Color(0xFFDC143C);
    canvas.drawLine(const Offset(0, 0), const Offset(-5, -4), paint);
    canvas.drawLine(const Offset(0, 0), const Offset(-5, 4), paint);

    canvas.restore();
  }

  void _drawFireParticle(Canvas canvas, FireParticle particle) {
    final progress = particle.lifetime / particle.maxLifetime;
    final paint = Paint()..color = particle.color.withOpacity(1 - progress);

    canvas.drawCircle(
      Offset(particle.position.x, particle.position.y),
      particle.size * (1 - progress * 0.5),
      paint,
    );
  }

  // ============================================
  // RENDU NIVEAU DINOSAURES
  // ============================================
  void _drawDinosaurScene(Canvas canvas) {
    // Effet de chaleur
    _drawHeatWave(canvas);

    // Volcan
    if (volcano != null) {
      _drawVolcano(canvas, volcano!);
    }

    // Coulees de lave
    for (final lava in lavaFlows) {
      _drawLavaFlow(canvas, lava);
    }

    // Palmiers
    for (final palm in palmTrees) {
      _drawPalmTree(canvas, palm);
    }

    // Fougeres
    for (final fern in ferns) {
      _drawFern(canvas, fern);
    }

    // Oeufs
    for (final egg in eggs) {
      _drawEgg(canvas, egg);
    }

    // Dinosaures
    for (final dino in dinosaurs) {
      _drawDinosaur(canvas, dino);
    }
  }

  void _drawHeatWave(Canvas canvas) {
    // Ondulation de chaleur
    final paint = Paint()
      ..color = const Color(
        0xFFFF4500,
      ).withOpacity(0.05 + sin(heatWavePhase) * 0.02);
    canvas.drawRect(
      Rect.fromLTWH(0, size.y * 0.7, size.x, size.y * 0.3),
      paint,
    );
  }

  void _drawVolcano(Canvas canvas, Volcano v) {
    final paint = Paint();

    // Montagne
    paint.color = const Color(0xFF4A4A4A);
    final mountainPath = Path();
    mountainPath.moveTo(v.position.x - v.width / 2, v.position.y);
    mountainPath.lineTo(v.position.x - v.width * 0.15, v.position.y - v.height);
    mountainPath.lineTo(v.position.x + v.width * 0.15, v.position.y - v.height);
    mountainPath.lineTo(v.position.x + v.width / 2, v.position.y);
    mountainPath.close();
    canvas.drawPath(mountainPath, paint);

    // Cratere
    paint.color = const Color(0xFF2F2F2F);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(v.position.x, v.position.y - v.height),
        width: v.width * 0.3,
        height: v.width * 0.1,
      ),
      paint,
    );

    // Lave dans le cratere
    final lavaGlow = 0.7 + sin(v.eruptionPhase) * 0.3;
    paint.color = Color.lerp(
      const Color(0xFFFF4500),
      const Color(0xFFFFD700),
      lavaGlow,
    )!;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(v.position.x, v.position.y - v.height + 5),
        width: v.width * 0.2,
        height: v.width * 0.06,
      ),
      paint,
    );

    // Eruption - particules de lave
    if (v.isErupting) {
      for (final particle in v.lavaParticles) {
        final particleOpacity = (1 - particle.lifetime / 2).clamp(0.0, 1.0);
        paint.color = particle.color.withOpacity(particleOpacity);
        canvas.drawCircle(
          Offset(particle.position.x, particle.position.y),
          particle.size,
          paint,
        );
      }
    }

    // Fumee
    paint.color = const Color(0xFF696969).withOpacity(0.4);
    for (int i = 0; i < 5; i++) {
      final smokeY = v.position.y - v.height - 20 - i * 30;
      final smokeX = v.position.x + sin(v.smokePhase + i * 0.5) * 20;
      final smokeSize = 20 + i * 15.0;

      canvas.drawCircle(
        Offset(smokeX, smokeY),
        smokeSize,
        paint..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      );
    }
    paint.maskFilter = null;
  }

  void _drawLavaFlow(Canvas canvas, LavaFlow lava) {
    final paint = Paint();

    // Dessiner plusieurs segments de lave
    final flowProgress = (sin(lava.flowPhase) + 1) / 2;

    paint.shader =
        LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFFFD700),
            const Color(0xFFFF4500),
            const Color(0xFF8B0000),
          ],
        ).createShader(
          Rect.fromPoints(
            Offset(lava.start.x, lava.start.y),
            Offset(lava.end.x, lava.end.y),
          ),
        );

    paint.strokeWidth = lava.width;
    paint.strokeCap = StrokeCap.round;
    paint.style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(lava.start.x, lava.start.y);

    // Chemin sinueux
    final midX = (lava.start.x + lava.end.x) / 2 + sin(lava.flowPhase) * 20;
    final midY = (lava.start.y + lava.end.y) / 2;
    path.quadraticBezierTo(midX, midY, lava.end.x, lava.end.y);

    canvas.drawPath(path, paint);

    // Lueur
    paint.shader = null;
    paint.color = const Color(0xFFFF4500).withOpacity(0.3);
    paint.strokeWidth = lava.width * 2;
    paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
    canvas.drawPath(path, paint);
    paint.maskFilter = null;
  }

  void _drawPalmTree(Canvas canvas, PalmTree palm) {
    final paint = Paint();
    final sway = sin(palm.swayPhase) * 5;

    // Tronc
    paint.color = const Color(0xFF8B4513);
    paint.strokeWidth = 8;
    paint.style = PaintingStyle.stroke;

    final trunkPath = Path();
    trunkPath.moveTo(palm.position.x, palm.position.y);
    trunkPath.quadraticBezierTo(
      palm.position.x + sway * 0.5,
      palm.position.y - palm.height * 0.5,
      palm.position.x + sway,
      palm.position.y - palm.height,
    );
    canvas.drawPath(trunkPath, paint);

    // Feuilles
    paint.color = const Color(0xFF228B22);
    paint.strokeWidth = 3;

    final leafTop = Offset(
      palm.position.x + sway,
      palm.position.y - palm.height,
    );
    for (int i = 0; i < 7; i++) {
      final angle = -pi + i * pi / 6 + sway * 0.02;
      final leafLength = palm.height * 0.4;

      final leafPath = Path();
      leafPath.moveTo(leafTop.dx, leafTop.dy);
      leafPath.quadraticBezierTo(
        leafTop.dx + cos(angle) * leafLength * 0.5,
        leafTop.dy + sin(angle) * leafLength * 0.3,
        leafTop.dx + cos(angle) * leafLength,
        leafTop.dy + sin(angle) * leafLength + 20,
      );
      canvas.drawPath(leafPath, paint);
    }
  }

  void _drawFern(Canvas canvas, Fern fern) {
    final paint = Paint()
      ..color = fern.color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final sway = sin(fern.swayPhase) * 3;

    // Plusieurs frondes
    for (int f = 0; f < 3; f++) {
      final angle = -pi / 2 + (f - 1) * 0.3 + sway * 0.05;

      final path = Path();
      path.moveTo(fern.position.x, fern.position.y);

      for (int i = 0; i < 8; i++) {
        final t = i / 8;
        final x = fern.position.x + cos(angle) * fern.height * t + sway * t;
        final y = fern.position.y + sin(angle) * fern.height * t;

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }

        // Petites feuilles laterales
        if (i > 0 && i < 7) {
          final leafSize = fern.height * 0.1 * (1 - t);
          canvas.drawLine(
            Offset(x, y),
            Offset(
              x + cos(angle + pi / 2) * leafSize,
              y + sin(angle + pi / 2) * leafSize,
            ),
            paint,
          );
          canvas.drawLine(
            Offset(x, y),
            Offset(
              x + cos(angle - pi / 2) * leafSize,
              y + sin(angle - pi / 2) * leafSize,
            ),
            paint,
          );
        }
      }

      canvas.drawPath(path, paint);
    }
  }

  void _drawEgg(Canvas canvas, Egg egg) {
    final paint = Paint()..color = egg.color;

    // Forme d'oeuf
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(egg.position.x, egg.position.y - egg.size * 0.6),
        width: egg.size,
        height: egg.size * 1.3,
      ),
      paint,
    );

    // Taches
    paint.color = egg.color.withOpacity(0.7);
    canvas.drawCircle(
      Offset(egg.position.x - egg.size * 0.2, egg.position.y - egg.size * 0.8),
      egg.size * 0.15,
      paint,
    );
    canvas.drawCircle(
      Offset(egg.position.x + egg.size * 0.15, egg.position.y - egg.size * 0.5),
      egg.size * 0.1,
      paint,
    );

    // Fissures si en train d'eclore
    if (egg.isCracking) {
      paint.color = const Color(0xFF2F2F2F);
      paint.strokeWidth = 1;
      paint.style = PaintingStyle.stroke;

      final crackIntensity = (sin(egg.crackPhase) + 1) / 2;
      if (crackIntensity > 0.3) {
        canvas.drawLine(
          Offset(egg.position.x, egg.position.y - egg.size),
          Offset(
            egg.position.x - egg.size * 0.2,
            egg.position.y - egg.size * 0.6,
          ),
          paint,
        );
        canvas.drawLine(
          Offset(
            egg.position.x - egg.size * 0.2,
            egg.position.y - egg.size * 0.6,
          ),
          Offset(
            egg.position.x + egg.size * 0.1,
            egg.position.y - egg.size * 0.4,
          ),
          paint,
        );
      }
    }
  }

  void _drawDinosaur(Canvas canvas, Dinosaur dino) {
    final paint = Paint();

    canvas.save();
    canvas.translate(dino.position.x, dino.position.y);
    if (!dino.facingLeft) {
      canvas.scale(-1, 1);
    }

    switch (dino.type) {
      case 0: // T-Rex
        _drawTRex(canvas, paint, dino);
        break;
      case 1: // Pterodactyle
        _drawPterodactyl(canvas, paint, dino);
        break;
      case 2: // Triceratops
        _drawTriceratops(canvas, paint, dino);
        break;
      case 3: // Velociraptor
        _drawVelociraptor(canvas, paint, dino);
        break;
      case 4: // Brontosaure
        _drawBrontosaurus(canvas, paint, dino);
        break;
    }

    canvas.restore();
  }

  void _drawTRex(Canvas canvas, Paint paint, Dinosaur dino) {
    final s = dino.size;
    final walkBob = sin(dino.animPhase) * 3;

    paint.color = dino.color;

    // Corps massif
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(0, walkBob),
        width: s * 0.8,
        height: s * 0.5,
      ),
      paint,
    );

    // Queue
    final tailPath = Path();
    tailPath.moveTo(s * 0.35, walkBob);
    tailPath.quadraticBezierTo(
      s * 0.7,
      walkBob + s * 0.1,
      s,
      walkBob + s * 0.05,
    );
    tailPath.quadraticBezierTo(s * 0.7, walkBob - s * 0.05, s * 0.35, walkBob);
    canvas.drawPath(tailPath, paint);

    // Cou et tete
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.35, -s * 0.15 + walkBob),
        width: s * 0.2,
        height: s * 0.35,
      ),
      paint,
    );

    // Tete
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.5, -s * 0.3 + walkBob),
        width: s * 0.35,
        height: s * 0.25,
      ),
      paint,
    );

    // Machoire
    paint.color = dino.color.withOpacity(0.8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.6, -s * 0.25 + walkBob),
        width: s * 0.2,
        height: s * 0.1,
      ),
      paint,
    );

    // Dents
    paint.color = Colors.white;
    for (int i = 0; i < 4; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
          -s * 0.7 + i * s * 0.05,
          -s * 0.22 + walkBob,
          s * 0.02,
          s * 0.05,
        ),
        paint,
      );
    }

    // Oeil
    paint.color = const Color(0xFFFFD700);
    canvas.drawCircle(Offset(-s * 0.45, -s * 0.35 + walkBob), s * 0.04, paint);
    paint.color = Colors.black;
    canvas.drawCircle(Offset(-s * 0.45, -s * 0.35 + walkBob), s * 0.02, paint);

    // Petits bras
    paint.color = dino.color;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.2, s * 0.05 + walkBob),
        width: s * 0.1,
        height: s * 0.06,
      ),
      paint,
    );

    // Jambes
    final legOffset = sin(dino.animPhase) * s * 0.05;
    paint.color = dino.color;
    canvas.drawRect(
      Rect.fromLTWH(
        -s * 0.1,
        s * 0.2 + walkBob,
        s * 0.12,
        s * 0.35 + legOffset,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(s * 0.1, s * 0.2 + walkBob, s * 0.12, s * 0.35 - legOffset),
      paint,
    );
  }

  void _drawPterodactyl(Canvas canvas, Paint paint, Dinosaur dino) {
    final s = dino.size;
    final wingAngle = sin(dino.animPhase) * 0.5;

    paint.color = dino.color;

    // Corps
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: s * 0.5, height: s * 0.2),
      paint,
    );

    // Ailes
    for (int side = -1; side <= 1; side += 2) {
      canvas.save();
      canvas.rotate(side * wingAngle);

      final wingPath = Path();
      wingPath.moveTo(0, 0);
      wingPath.lineTo(s * 0.8, -s * 0.3 * side);
      wingPath.lineTo(s * 0.9, -s * 0.1 * side);
      wingPath.lineTo(s * 0.7, -s * 0.05 * side);
      wingPath.lineTo(s * 0.5, -s * 0.15 * side);
      wingPath.close();
      canvas.drawPath(wingPath, paint);

      canvas.restore();
    }

    // Tete avec crete
    final headPath = Path();
    headPath.moveTo(-s * 0.2, 0);
    headPath.lineTo(-s * 0.5, -s * 0.05);
    headPath.lineTo(-s * 0.3, -s * 0.2);
    headPath.lineTo(-s * 0.15, -s * 0.1);
    headPath.close();
    canvas.drawPath(headPath, paint);

    // Bec
    paint.color = const Color(0xFFDEB887);
    final beakPath = Path();
    beakPath.moveTo(-s * 0.5, -s * 0.05);
    beakPath.lineTo(-s * 0.7, 0);
    beakPath.lineTo(-s * 0.5, s * 0.02);
    beakPath.close();
    canvas.drawPath(beakPath, paint);

    // Oeil
    paint.color = Colors.black;
    canvas.drawCircle(Offset(-s * 0.35, -s * 0.08), 2, paint);
  }

  void _drawTriceratops(Canvas canvas, Paint paint, Dinosaur dino) {
    final s = dino.size;
    final walkBob = sin(dino.animPhase) * 2;

    paint.color = dino.color;

    // Corps
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(0, walkBob),
        width: s * 0.9,
        height: s * 0.5,
      ),
      paint,
    );

    // Collerette
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(-s * 0.35, -s * 0.1 + walkBob),
        width: s * 0.5,
        height: s * 0.6,
      ),
      -pi * 0.7,
      pi * 0.4,
      true,
      paint,
    );

    // Tete
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.5, s * 0.05 + walkBob),
        width: s * 0.25,
        height: s * 0.2,
      ),
      paint,
    );

    // Cornes
    paint.color = const Color(0xFFFFFACD);
    // Corne centrale
    canvas.drawLine(
      Offset(-s * 0.55, -s * 0.05 + walkBob),
      Offset(-s * 0.7, -s * 0.2 + walkBob),
      paint..strokeWidth = 3,
    );
    // Cornes laterales
    canvas.drawLine(
      Offset(-s * 0.4, -s * 0.15 + walkBob),
      Offset(-s * 0.5, -s * 0.35 + walkBob),
      paint,
    );
    canvas.drawLine(
      Offset(-s * 0.35, -s * 0.05 + walkBob),
      Offset(-s * 0.45, -s * 0.25 + walkBob),
      paint,
    );

    // Bec
    paint.color = const Color(0xFFDEB887);
    paint.style = PaintingStyle.fill;
    final beakPath = Path();
    beakPath.moveTo(-s * 0.6, s * 0.05 + walkBob);
    beakPath.lineTo(-s * 0.7, s * 0.1 + walkBob);
    beakPath.lineTo(-s * 0.6, s * 0.12 + walkBob);
    beakPath.close();
    canvas.drawPath(beakPath, paint);

    // Oeil
    paint.color = Colors.black;
    canvas.drawCircle(Offset(-s * 0.45, s * 0.02 + walkBob), 3, paint);

    // Queue
    paint.color = dino.color;
    final tailPath = Path();
    tailPath.moveTo(s * 0.4, walkBob);
    tailPath.quadraticBezierTo(s * 0.6, walkBob + s * 0.1, s * 0.7, walkBob);
    tailPath.quadraticBezierTo(s * 0.6, walkBob - s * 0.05, s * 0.4, walkBob);
    canvas.drawPath(tailPath, paint);

    // Pattes
    final legOffset = sin(dino.animPhase) * s * 0.03;
    canvas.drawRect(
      Rect.fromLTWH(
        -s * 0.2,
        s * 0.2 + walkBob,
        s * 0.12,
        s * 0.25 + legOffset,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(s * 0.1, s * 0.2 + walkBob, s * 0.12, s * 0.25 - legOffset),
      paint,
    );
  }

  void _drawVelociraptor(Canvas canvas, Paint paint, Dinosaur dino) {
    final s = dino.size;
    final runBob = sin(dino.animPhase * 2) * 3;

    paint.color = dino.color;

    // Corps incline
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(0, runBob),
        width: s * 0.6,
        height: s * 0.25,
      ),
      paint,
    );

    // Queue longue
    final tailPath = Path();
    tailPath.moveTo(s * 0.25, runBob);
    tailPath.quadraticBezierTo(
      s * 0.5,
      runBob - s * 0.1,
      s * 0.8,
      runBob - s * 0.15,
    );
    tailPath.quadraticBezierTo(s * 0.5, runBob - s * 0.05, s * 0.25, runBob);
    canvas.drawPath(tailPath, paint);

    // Cou
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.25, -s * 0.1 + runBob),
        width: s * 0.1,
        height: s * 0.2,
      ),
      paint,
    );

    // Tete
    final headPath = Path();
    headPath.moveTo(-s * 0.25, -s * 0.15 + runBob);
    headPath.lineTo(-s * 0.5, -s * 0.2 + runBob);
    headPath.lineTo(-s * 0.5, -s * 0.1 + runBob);
    headPath.lineTo(-s * 0.25, -s * 0.05 + runBob);
    headPath.close();
    canvas.drawPath(headPath, paint);

    // Dents
    paint.color = Colors.white;
    for (int i = 0; i < 3; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
          -s * 0.45 + i * s * 0.05,
          -s * 0.12 + runBob,
          s * 0.02,
          s * 0.03,
        ),
        paint,
      );
    }

    // Oeil
    paint.color = const Color(0xFFFF6600);
    canvas.drawCircle(Offset(-s * 0.35, -s * 0.17 + runBob), 2, paint);

    // Bras avec griffes
    paint.color = dino.color;
    canvas.drawLine(
      Offset(-s * 0.15, s * 0.05 + runBob),
      Offset(-s * 0.25, s * 0.15 + runBob),
      paint..strokeWidth = 2,
    );

    // Pattes avec griffe caracteristique
    final legOffset = sin(dino.animPhase * 2) * s * 0.1;
    paint.strokeWidth = 3;
    canvas.drawLine(
      Offset(-s * 0.05, s * 0.1 + runBob),
      Offset(-s * 0.1, s * 0.35 + runBob + legOffset),
      paint,
    );
    canvas.drawLine(
      Offset(s * 0.1, s * 0.1 + runBob),
      Offset(s * 0.05, s * 0.35 + runBob - legOffset),
      paint,
    );
  }

  void _drawBrontosaurus(Canvas canvas, Paint paint, Dinosaur dino) {
    final s = dino.size;
    final sway = sin(dino.animPhase * 0.5) * 5;

    paint.color = dino.color;

    // Corps massif
    canvas.drawOval(
      Rect.fromCenter(center: Offset(0, 0), width: s * 0.7, height: s * 0.4),
      paint,
    );

    // Long cou
    final neckPath = Path();
    neckPath.moveTo(-s * 0.3, -s * 0.1);
    neckPath.quadraticBezierTo(
      -s * 0.5 + sway * 0.3,
      -s * 0.4,
      -s * 0.6 + sway * 0.5,
      -s * 0.6,
    );
    neckPath.quadraticBezierTo(
      -s * 0.55 + sway * 0.5,
      -s * 0.65,
      -s * 0.5 + sway * 0.4,
      -s * 0.6,
    );
    neckPath.quadraticBezierTo(
      -s * 0.4 + sway * 0.2,
      -s * 0.35,
      -s * 0.25,
      -s * 0.05,
    );
    canvas.drawPath(neckPath, paint);

    // Petite tete
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-s * 0.6 + sway * 0.5, -s * 0.65),
        width: s * 0.15,
        height: s * 0.1,
      ),
      paint,
    );

    // Oeil
    paint.color = Colors.black;
    canvas.drawCircle(Offset(-s * 0.55 + sway * 0.5, -s * 0.67), 2, paint);

    // Longue queue
    paint.color = dino.color;
    final tailPath = Path();
    tailPath.moveTo(s * 0.3, 0);
    tailPath.quadraticBezierTo(
      s * 0.6,
      s * 0.1 - sway * 0.2,
      s * 0.9,
      s * 0.05 - sway * 0.3,
    );
    tailPath.quadraticBezierTo(s * 0.6, 0 - sway * 0.2, s * 0.3, -s * 0.05);
    canvas.drawPath(tailPath, paint);

    // Pattes massives
    for (int i = 0; i < 4; i++) {
      final x = -s * 0.2 + (i % 2) * s * 0.35;
      final legPhase = (i < 2 ? 0 : pi) + dino.animPhase * 0.5;
      final legY = s * 0.15 + sin(legPhase) * s * 0.02;

      canvas.drawRect(Rect.fromLTWH(x, legY, s * 0.1, s * 0.25), paint);
    }
  }
}
