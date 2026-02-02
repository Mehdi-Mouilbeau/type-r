import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../rtype_game.dart';
import '../level_manager.dart';

class ParallaxBackgroundComponent extends PositionComponent
    with HasGameReference<RTypeGame> {
  final LevelType levelType;

  final List<Star> stars = [];
  final List<Planet> planets = [];
  final List<Nebula> nebulas = [];

  final Random random = Random();
  bool _initialized = false;

  ParallaxBackgroundComponent({required this.levelType});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // ⚠️ Rien ici : sur mobile size peut être (0,0) au premier frame
  }

  @override
  void onGameResize(Vector2 gameSize) {
    super.onGameResize(gameSize);

    size = gameSize;
    if (size.x <= 0 || size.y <= 0) return;

    if (_initialized) return;
    _initialized = true;

    stars.clear();
    planets.clear();
    nebulas.clear();

    switch (levelType) {
      case LevelType.level1_stars:
        _createDefaultStars();
        break;
      case LevelType.level2_fastStars:
        _createFastStars();
        _createNebulas();
        break;
      case LevelType.level3_planets:
        _createSlowStars();
        _createPlanets();
        break;
    }
  }

  // =====================================================
  // STAR GENERATION
  // =====================================================
  void _createDefaultStars() {
    for (int i = 0; i < 100; i++) {
      stars.add(_randomStar(
        speedMin: 20,
        speedMax: 80,
        sizeMin: 1,
        sizeMax: 2,
        color: random.nextDouble() > 0.8
            ? const Color(0xFF87CEEB)
            : Colors.white,
      ));
    }
  }

  void _createFastStars() {
    for (int i = 0; i < 60; i++) {
      stars.add(_randomStar(
        speedMin: 100,
        speedMax: 250,
        sizeMin: 1,
        sizeMax: 2,
        layer: 0,
        color: _randomWarmStarColor(),
      ));
    }

    for (int i = 0; i < 40; i++) {
      stars.add(_randomStar(
        speedMin: 250,
        speedMax: 450,
        sizeMin: 2,
        sizeMax: 4,
        layer: 1,
        hasTrail: true,
        color: random.nextBool()
            ? const Color(0xFFFFD700)
            : const Color(0xFFFF4500),
      ));
    }
  }

  void _createSlowStars() {
    for (int i = 0; i < 80; i++) {
      stars.add(_randomStar(
        speedMin: 10,
        speedMax: 40,
        sizeMin: 0.5,
        sizeMax: 1.5,
      ));
    }
  }

  Star _randomStar({
    required double speedMin,
    required double speedMax,
    required double sizeMin,
    required double sizeMax,
    Color color = Colors.white,
    int layer = 0,
    bool hasTrail = false,
  }) {
    return Star(
      position: Vector2(
        random.nextDouble() * size.x,
        random.nextDouble() * size.y,
      ),
      speed: speedMin + random.nextDouble() * (speedMax - speedMin),
      size: sizeMin + random.nextDouble() * (sizeMax - sizeMin),
      brightness: 0.3 + random.nextDouble() * 0.7,
      color: color,
      layer: layer,
      hasTrail: hasTrail,
    );
  }

  Color _randomWarmStarColor() {
    final r = random.nextDouble();
    if (r < 0.4) return const Color(0xFFFFD700);
    if (r < 0.7) return const Color(0xFFFF6347);
    return const Color(0xFFFF4500);
  }

  // =====================================================
  // NEBULAS & PLANETS
  // =====================================================
  void _createNebulas() {
    for (int i = 0; i < 3; i++) {
      nebulas.add(Nebula(
        position: Vector2(
          size.x + random.nextDouble() * size.x,
          random.nextDouble() * size.y,
        ),
        radius: 200 + random.nextDouble() * 300,
        speed: 30 + random.nextDouble() * 20,
        color: random.nextBool()
            ? const Color(0xFFFF4500).withOpacity(0.1)
            : const Color(0xFFFFD700).withOpacity(0.1),
      ));
    }
  }

  void _createPlanets() {
    // grosse planète
    planets.add(
      Planet(
        position: Vector2(size.x * 0.8, size.y * 0.3),
        radius: 150,
        speed: 5,
        colors: const [
          Color(0xFF8B4513),
          Color(0xFFD2691E),
          Color(0xFFA0522D),
        ],
        hasRings: true,
        ringColor: const Color(0xFFDEB887).withOpacity(0.5),
        isMoon: false,
      ),
    );

    // planètes moyennes
    for (int i = 0; i < 3; i++) {
      final colors = _randomPlanetColors();
      planets.add(
        Planet(
          position: Vector2(
            size.x + 200 + random.nextDouble() * 500,
            50 + random.nextDouble() * (size.y - 100),
          ),
          radius: 40 + random.nextDouble() * 60,
          speed: 15 + random.nextDouble() * 25,
          colors: colors,
          hasRings: random.nextDouble() > 0.7,
          ringColor: colors.first.withOpacity(0.3),
          isMoon: false,
        ),
      );
    }

    // petites lunes/astéroïdes
    for (int i = 0; i < 8; i++) {
      planets.add(
        Planet(
          position: Vector2(
            size.x + random.nextDouble() * 300,
            random.nextDouble() * size.y,
          ),
          radius: 10 + random.nextDouble() * 20,
          speed: 40 + random.nextDouble() * 40,
          colors: [
            Colors.grey.shade600,
            Colors.grey.shade400,
            Colors.grey.shade500,
          ],
          hasRings: false,
          ringColor: Colors.grey.withOpacity(0.3),
          isMoon: true,
        ),
      );
    }
  }

  List<Color> _randomPlanetColors() {
    const palettes = [
      [Color(0xFFCD5C5C), Color(0xFF8B0000), Color(0xFFB22222)],
      [Color(0xFF4169E1), Color(0xFF000080), Color(0xFF1E90FF)],
      [Color(0xFF228B22), Color(0xFF006400), Color(0xFF32CD32)],
      [Color(0xFF9932CC), Color(0xFF4B0082), Color(0xFF8A2BE2)],
    ];
    return palettes[random.nextInt(palettes.length)];
  }

  // =====================================================
  // RENDER
  // =====================================================
  @override
  void render(Canvas canvas) {
    if (!_initialized) return;

    super.render(canvas);

    _drawBackground(canvas);

    for (final nebula in nebulas) {
      _drawNebula(canvas, nebula);
    }

    for (final star in stars.where((s) => s.layer == 0)) {
      _drawStar(canvas, star);
    }

    for (final planet in planets) {
      _drawPlanet(canvas, planet);
    }

    for (final star in stars.where((s) => s.layer == 1)) {
      _drawStar(canvas, star);
    }
  }

  void _drawBackground(Canvas canvas) {
    final colors = switch (levelType) {
      LevelType.level1_stars => const [
          Color(0xFF0D0D1A),
          Color(0xFF1A1A2E),
          Color(0xFF16213E),
        ],
      LevelType.level2_fastStars => const [
          Color(0xFF1A0A0A),
          Color(0xFF2D1810),
          Color(0xFF1A1005),
        ],
      LevelType.level3_planets => const [
          Color(0xFF0A0A1A),
          Color(0xFF15102A),
          Color(0xFF0D1520),
        ],
    };

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
      ).createShader(Rect.fromLTWH(0, 0, size.x, size.y));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }

  void _drawStar(Canvas canvas, Star star) {
    // trail optionnel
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

    canvas.drawCircle(
      Offset(star.position.x, star.position.y),
      star.size,
      paint,
    );

    // halo si grosse étoile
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

    // ombre légère
    if (!planet.isMoon) {
      final shadowPaint = Paint()..color = Colors.black.withOpacity(0.4);
      canvas.drawCircle(center + const Offset(5, 5), planet.radius, shadowPaint);
    }

    // corps avec radial gradient
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.5, -0.5),
        colors: planet.colors,
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: planet.radius));

    canvas.drawCircle(center, planet.radius, bodyPaint);

    // anneaux
    if (planet.hasRings) {
      final ringPaint = Paint()
        ..shader = null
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

    // détails lune
    if (planet.isMoon) {
      final craterPaint = Paint()
        ..shader = null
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

  // =====================================================
  // UPDATE
  // =====================================================
  @override
  void update(double dt) {
    if (!_initialized) return;
    super.update(dt);

    for (final star in stars) {
      star.position.x -= star.speed * dt;
      if (star.position.x < -20) {
        star.position.x = size.x + 20;
        star.position.y = random.nextDouble() * size.y;
      }
    }

    for (final nebula in nebulas) {
      nebula.position.x -= nebula.speed * dt;
      if (nebula.position.x < -nebula.radius) {
        nebula.position.x = size.x + nebula.radius;
        nebula.position.y = random.nextDouble() * size.y;
      }
    }

    for (final planet in planets) {
      planet.position.x -= planet.speed * dt;
      if (planet.position.x < -planet.radius * 3) {
        planet.position.x = size.x + planet.radius * 3 + random.nextDouble() * 200;
        planet.position.y = 50 + random.nextDouble() * (size.y - 100);
      }
    }
  }
}

// =====================================================
// DATA CLASSES
// =====================================================
class Star {
  Vector2 position;
  double speed;
  double size;
  double brightness;
  Color color;
  int layer;
  bool hasTrail;

  Star({
    required this.position,
    required this.speed,
    required this.size,
    required this.brightness,
    required this.color,
    required this.layer,
    required this.hasTrail,
  });
}

class Planet {
  Vector2 position;
  double radius;
  double speed;
  List<Color> colors;
  bool hasRings;
  Color ringColor;
  bool isMoon;

  Planet({
    required this.position,
    required this.radius,
    required this.speed,
    required this.colors,
    required this.hasRings,
    required this.ringColor,
    required this.isMoon,
  });
}

class Nebula {
  Vector2 position;
  double radius;
  double speed;
  Color color;

  Nebula({
    required this.position,
    required this.radius,
    required this.speed,
    required this.color,
  });
}