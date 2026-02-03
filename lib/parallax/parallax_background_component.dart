import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:rtype/game/level_manager.dart';
import 'package:rtype/game/rtype_game.dart';

import 'parallax_layers.dart';
import 'parallax_models.dart';
import 'parallax_update.dart';

class ParallaxBackgroundComponent extends PositionComponent
    with HasGameReference<RTypeGame> {
  final LevelType levelType;
  final Random random = Random();

  bool _initialized = false;
  bool get initialized => _initialized;

  // DATA
  final stars = <Star>[];
  final planets = <Planet>[];
  final nebulas = <Nebula>[];
  final asteroids = <Asteroid>[];
  final mountains = <Mountain>[];
  final clouds = <Cloud>[];
  final crystals = <Crystal>[];
  final warpLines = <WarpLine>[];
  final bhParticles = <BlackHoleParticle>[];

  Vector2? blackHoleCenter;
  double blackHoleRotation = 0;
  double rainbowPhase = 0;
  double flashTimer = 0;
  Color currentFlashColor = Colors.black;

  ParallaxBackgroundComponent({required this.levelType});

  @override
  void onGameResize(Vector2 gameSize) {
    super.onGameResize(gameSize);
    size = gameSize;
    if (_initialized || size.x <= 0 || size.y <= 0) return;
    _initialized = true;

    _clear();

    switch (levelType) {
      case LevelType.level1_stars:
        createDefaultStars();
        break;
      case LevelType.level2_fastStars:
        createFastStars();
        createNebulas();
        break;
      case LevelType.level3_planets:
        createSlowStars();
        createPlanets();
        break;
      case LevelType.level4_greenTurquoise:
        createGreenTurquoiseStars();
        break;
      case LevelType.level5_asteroids:
        createAsteroidField();
        break;
      case LevelType.level6_flashingRainbow:
        createRainbowStars();
        break;
      case LevelType.level7_mountains:
        createMountainScene();
        break;
      case LevelType.level8_blackHole:
        createBlackHoleScene();
        break;
      case LevelType.level9_crystalCave:
        createCrystalCave();
        break;
      case LevelType.level10_warpSpeed:
        createWarpSpeed();
        break;
    }
  }

  void _clear() {
    stars.clear();
    planets.clear();
    nebulas.clear();
    asteroids.clear();
    mountains.clear();
    clouds.clear();
    crystals.clear();
    warpLines.clear();
    bhParticles.clear();
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    renderLayers(canvas); // extension
  }

  @override
  void update(double dt) {
    super.update(dt);
    updateParallax(dt); // extension
  }

  // =====================================================
  // STAR GENERATION
  // =====================================================
  void createDefaultStars() {
    for (int i = 0; i < 100; i++) {
      stars.add(
        _randomStar(
          speedMin: 20,
          speedMax: 80,
          sizeMin: 1,
          sizeMax: 2,
          color: random.nextDouble() > 0.8
              ? const Color(0xFF87CEEB)
              : Colors.white,
        ),
      );
    }
  }

  void createFastStars() {
    for (int i = 0; i < 60; i++) {
      stars.add(
        _randomStar(
          speedMin: 100,
          speedMax: 250,
          sizeMin: 1,
          sizeMax: 2,
          layer: 0,
          color: _randomWarmStarColor(),
        ),
      );
    }

    for (int i = 0; i < 40; i++) {
      stars.add(
        _randomStar(
          speedMin: 250,
          speedMax: 450,
          sizeMin: 2,
          sizeMax: 4,
          layer: 1,
          hasTrail: true,
          color: random.nextBool()
              ? const Color(0xFFFFD700)
              : const Color(0xFFFF4500),
        ),
      );
    }
  }

  void createSlowStars() {
    for (int i = 0; i < 80; i++) {
      stars.add(
        _randomStar(speedMin: 10, speedMax: 40, sizeMin: 0.5, sizeMax: 1.5),
      );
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
  void createNebulas() {
    for (int i = 0; i < 3; i++) {
      nebulas.add(
        Nebula(
          position: Vector2(
            size.x + random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          radius: 200 + random.nextDouble() * 300,
          speed: 30 + random.nextDouble() * 20,
          color: random.nextBool()
              ? const Color(0xFFFF4500).withOpacity(0.1)
              : const Color(0xFFFFD700).withOpacity(0.1),
        ),
      );
    }
  }

  void createPlanets() {
    planets.add(
      Planet(
        position: Vector2(size.x * 0.8, size.y * 0.3),
        radius: 150,
        speed: 5,
        colors: const [Color(0xFF8B4513), Color(0xFFD2691E), Color(0xFFA0522D)],
        hasRings: true,
        ringColor: const Color(0xFFDEB887).withOpacity(0.5),
        isMoon: false,
      ),
    );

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
  // LEVEL 4 - GREEN/TURQUOISE
  // =====================================================
  void createGreenTurquoiseStars() {
    for (int i = 0; i < 80; i++) {
      final c = random.nextDouble();
      final starColor = c < 0.4
          ? const Color(0xFF00FF7F)
          : c < 0.7
              ? const Color(0xFF40E0D0)
              : c < 0.9
                  ? const Color(0xFF00FA9A)
                  : const Color(0xFF7FFFD4);

      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 60 + random.nextDouble() * 100,
          size: 1 + random.nextDouble() * 2.5,
          brightness: 0.5 + random.nextDouble() * 0.5,
          color: starColor,
          layer: 0,
        ),
      );
    }

    for (int i = 0; i < 30; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 120 + random.nextDouble() * 80,
          size: 2 + random.nextDouble() * 3,
          brightness: 0.7 + random.nextDouble() * 0.3,
          color: random.nextDouble() > 0.5
              ? const Color(0xFF00FF7F)
              : const Color(0xFF40E0D0),
          layer: 1,
          hasTrail: true,
        ),
      );
    }

    for (int i = 0; i < 4; i++) {
      nebulas.add(
        Nebula(
          position: Vector2(random.nextDouble() * size.x * 2, random.nextDouble() * size.y),
          radius: 150 + random.nextDouble() * 200,
          speed: 20 + random.nextDouble() * 15,
          color: (random.nextDouble() > 0.5
                  ? const Color(0xFF00FF7F)
                  : const Color(0xFF40E0D0))
              .withOpacity(0.08),
        ),
      );
    }
  }

  // =====================================================
  // LEVEL 5 - ASTEROIDS
  // =====================================================
  void createAsteroidField() {
    for (int i = 0; i < 50; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 10 + random.nextDouble() * 20,
          size: 0.5 + random.nextDouble(),
          brightness: 0.2 + random.nextDouble() * 0.3,
          color: Colors.white,
          layer: 0,
        ),
      );
    }

    for (int i = 0; i < 25; i++) {
      asteroids.add(_createRandomAsteroid());
    }
  }

  Asteroid _createRandomAsteroid() {
    final radius = 15 + random.nextDouble() * 50;

    final points = <Offset>[];
    final numPoints = 7 + random.nextInt(5);
    for (int j = 0; j < numPoints; j++) {
      final angle = (j / numPoints) * 2 * pi;
      final variation = 0.6 + random.nextDouble() * 0.4;
      points.add(Offset(cos(angle) * radius * variation, sin(angle) * radius * variation));
    }

    final colors = [
      const Color(0xFF696969),
      const Color(0xFF808080),
      const Color(0xFF8B4513),
      const Color(0xFFA0522D),
      const Color(0xFF6B4423),
      const Color(0xFF4A4A4A),
    ];

    return Asteroid(
      position: Vector2(
        random.nextDouble() * (size.x + 200) - 100,
        -radius - random.nextDouble() * size.y,
      ),
      radius: radius,
      speedX: -30 + random.nextDouble() * 60,
      speedY: 80 + random.nextDouble() * 120,
      rotation: random.nextDouble() * 2 * pi,
      rotationSpeed: (random.nextDouble() - 0.5) * 2,
      shape: points,
      color: colors[random.nextInt(colors.length)],
    );
  }

  // =====================================================
  // LEVEL 6 - RAINBOW FLASH
  // =====================================================
  void createRainbowStars() {
    for (int i = 0; i < 100; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 40 + random.nextDouble() * 60,
          size: 1 + random.nextDouble() * 2,
          brightness: 0.5 + random.nextDouble() * 0.5,
          color: Colors.white,
          layer: 0,
        ),
      );
    }
  }

  // =====================================================
  // LEVEL 7 - MOUNTAINS
  // =====================================================
  void createMountainScene() {
    mountains.add(
      Mountain(
        peaks: _generateMountainPeaks(size.x * 2, size.y * 0.7, 0.3, 8),
        color: const Color(0xFF4A6080),
        parallaxSpeed: 10,
      ),
    );

    mountains.add(
      Mountain(
        peaks: _generateMountainPeaks(size.x * 2, size.y * 0.5, 0.45, 10),
        color: const Color(0xFF3D5040),
        parallaxSpeed: 25,
      ),
    );

    mountains.add(
      Mountain(
        peaks: _generateMountainPeaks(size.x * 2, size.y * 0.3, 0.6, 12),
        color: const Color(0xFF2D4030),
        parallaxSpeed: 50,
      ),
    );

    for (int i = 0; i < 15; i++) {
      clouds.add(
        Cloud(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            20 + random.nextDouble() * (size.y * 0.4),
          ),
          width: 80 + random.nextDouble() * 150,
          height: 30 + random.nextDouble() * 50,
          speed: 15 + random.nextDouble() * 25,
          opacity: 0.3 + random.nextDouble() * 0.4,
        ),
      );
    }

    for (int i = 0; i < 30; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y * 0.4),
          speed: 5 + random.nextDouble() * 10,
          size: 0.5 + random.nextDouble(),
          brightness: 0.3 + random.nextDouble() * 0.3,
          color: Colors.white,
          layer: 0,
        ),
      );
    }
  }

  List<Offset> _generateMountainPeaks(
    double width,
    double baseY,
    double heightFactor,
    int numPeaks,
  ) {
    final peaks = <Offset>[];
    final segmentWidth = width / numPeaks;

    peaks.add(Offset(0, size.y));

    for (int i = 0; i <= numPeaks; i++) {
      final x = i * segmentWidth;
      final peakHeight = size.y * heightFactor * (0.5 + random.nextDouble() * 0.5);
      final y = baseY + size.y - baseY - peakHeight;

      if (i > 0) {
        peaks.add(
          Offset(
            x - segmentWidth * 0.5,
            baseY + size.y - baseY - peakHeight * 0.3,
          ),
        );
      }
      peaks.add(Offset(x, y));
    }

    peaks.add(Offset(width, size.y));
    return peaks;
  }

  // =====================================================
  // LEVEL 8 - BLACK HOLE
  // =====================================================
  void createBlackHoleScene() {
    blackHoleCenter = Vector2(size.x * 0.7, size.y * 0.5);

    for (int i = 0; i < 150; i++) {
      final angle = random.nextDouble() * 2 * pi;
      final distance = 50 + random.nextDouble() * 400;

      final colors = [
        const Color(0xFF9400D3),
        const Color(0xFF4B0082),
        const Color(0xFFFF4500),
        const Color(0xFFFF6347),
        const Color(0xFFFFD700),
      ];

      bhParticles.add(
        BlackHoleParticle(
          position: Vector2(
            blackHoleCenter!.x + cos(angle) * distance,
            blackHoleCenter!.y + sin(angle) * distance,
          ),
          angle: angle,
          distance: distance,
          speed: 0.5 + random.nextDouble() * 1.5,
          size: 1 + random.nextDouble() * 3,
          color: colors[random.nextInt(colors.length)],
        ),
      );
    }

    for (int i = 0; i < 60; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 5 + random.nextDouble() * 15,
          size: 0.5 + random.nextDouble() * 1.5,
          brightness: 0.2 + random.nextDouble() * 0.4,
          color: const Color(0xFF9400D3).withOpacity(0.5),
          layer: 0,
        ),
      );
    }
  }

  // =====================================================
  // LEVEL 9 - CRYSTAL CAVE
  // =====================================================
  void createCrystalCave() {
    for (int i = 0; i < 20; i++) {
      crystals.add(
        Crystal(
          position: Vector2(random.nextDouble() * size.x * 1.5, 0),
          height: 40 + random.nextDouble() * 100,
          width: 15 + random.nextDouble() * 30,
          color: _getRandomCrystalColor(),
          shimmerPhase: random.nextDouble() * 2 * pi,
          isTop: true,
        ),
      );
    }

    for (int i = 0; i < 20; i++) {
      crystals.add(
        Crystal(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 30 + random.nextDouble() * 80,
          width: 12 + random.nextDouble() * 25,
          color: _getRandomCrystalColor(),
          shimmerPhase: random.nextDouble() * 2 * pi,
          isTop: false,
        ),
      );
    }

    for (int i = 0; i < 40; i++) {
      stars.add(
        Star(
          position: Vector2(random.nextDouble() * size.x, random.nextDouble() * size.y),
          speed: 10 + random.nextDouble() * 30,
          size: 1 + random.nextDouble() * 2,
          brightness: 0.5 + random.nextDouble() * 0.5,
          color: _getRandomCrystalColor(),
          layer: 0,
        ),
      );
    }
  }

  Color _getRandomCrystalColor() {
    final colors = [
      const Color(0xFF00CED1),
      const Color(0xFF00FFFF),
      const Color(0xFFE0FFFF),
      const Color(0xFF7FFFD4),
      const Color(0xFF00FA9A),
      const Color(0xFFADD8E6),
      const Color(0xFFB0E0E6),
    ];
    return colors[random.nextInt(colors.length)];
  }

  // =====================================================
  // LEVEL 10 - WARP SPEED
  // =====================================================
  void createWarpSpeed() {
    final centerX = size.x / 2;
    final centerY = size.y / 2;

    for (int i = 0; i < 200; i++) {
      final angle = random.nextDouble() * 2 * pi;
      final startDist = 10 + random.nextDouble() * 50;
      final length = 100 + random.nextDouble() * 300;

      final colors = [
        Colors.white,
        const Color(0xFF00FFFF),
        const Color(0xFF87CEEB),
        const Color(0xFFADD8E6),
        const Color(0xFF00BFFF),
      ];

      warpLines.add(
        WarpLine(
          start: Vector2(centerX + cos(angle) * startDist, centerY + sin(angle) * startDist),
          end: Vector2(
            centerX + cos(angle) * (startDist + length),
            centerY + sin(angle) * (startDist + length),
          ),
          speed: 500 + random.nextDouble() * 500,
          color: colors[random.nextInt(colors.length)],
          thickness: 1 + random.nextDouble() * 3,
        ),
      );
    }
  }
}