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

  // Niveau sous-marin
  final List<Bubble> bubbles = [];
  final List<SeaCreature> seaCreatures = [];
  final List<Seaweed> seaweeds = [];
  final List<CoralReef> corals = [];
  double waterWavePhase = 0;

  // Niveau tempete
  final List<RainDrop> rainDrops = [];
  final List<Lightning> lightnings = [];
  final List<StormCloud> stormClouds = [];
  final List<Debris> debris = [];
  Tornado? tornado;
  double stormFlashOpacity = 0;
  double windStrength = 0;
  double windDirection = 0;

  // Niveau ville
  final List<Building> buildings = [];
  final List<Car> cars = [];
  final List<StreetLight> streetLights = [];
  double cityLightFlicker = 0;

  // Niveau aliens
  final List<Ufo> ufos = [];
  final List<AlienPlant> alienPlants = [];
  final List<FloatingRock> floatingRocks = [];
  final List<EnergyOrb> energyOrbs = [];
  AlienPortal? alienPortal;
  double alienAtmospherePhase = 0;

  // Niveau horreur
  final List<Ghost> ghosts = [];
  final List<GraveTombs> graves = [];
  final List<DeadTree> deadTrees = [];
  final List<Bat> bats = [];
  final List<Pumpkin> pumpkins = [];
  final List<BloodDrip> bloodDrips = [];
  double horrorFlicker = 0;
  double fogPhase = 0;

  // Niveau foret
  final List<ForestTree> forestTrees = [];
  final List<Mushroom> mushrooms = [];
  final List<Firefly> fireflies = [];
  final List<ForestAnimal> forestAnimals = [];
  final List<FallingLeaf> fallingLeaves = [];
  final List<Flower> flowers = [];
  double sunRayPhase = 0;

  // Niveau medieval
  final List<Castle> castles = [];
  final List<Dragon> dragons = [];
  final List<MedievalFlag> medievalFlags = [];
  final List<Knight> knights = [];
  final List<FireParticle> fireParticles = [];
  final List<Arrow> arrows = [];
  double battlePhase = 0;

  // Niveau dinosaures
  Volcano? volcano;
  final List<Dinosaur> dinosaurs = [];
  final List<PalmTree> palmTrees = [];
  final List<LavaFlow> lavaFlows = [];
  final List<Fern> ferns = [];
  final List<Egg> eggs = [];
  double volcanoPhase = 0;
  double heatWavePhase = 0;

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
      case LevelType.level11_underwater:
        createUnderwaterScene();
        break;
      case LevelType.level12_storm:
        createStormScene();
        break;
      case LevelType.level13_city:
        createCityScene();
        break;
      case LevelType.level14_aliens:
        createAlienScene();
        break;
      case LevelType.level15_horror:
        createHorrorScene();
        break;
      case LevelType.level16_forest:
        createForestScene();
        break;
      case LevelType.level17_medieval:
        createMedievalScene();
        break;
      case LevelType.level18_dinosaurs:
        createDinosaurScene();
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
    bubbles.clear();
    seaCreatures.clear();
    seaweeds.clear();
    corals.clear();

    rainDrops.clear();
    lightnings.clear();
    stormClouds.clear();
    debris.clear();
    tornado = null;

    buildings.clear();
    cars.clear();
    streetLights.clear();

    ufos.clear();
    alienPlants.clear();
    floatingRocks.clear();
    energyOrbs.clear();
    alienPortal = null;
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
          position: Vector2(
            random.nextDouble() * size.x * 2,
            random.nextDouble() * size.y,
          ),
          radius: 150 + random.nextDouble() * 200,
          speed: 20 + random.nextDouble() * 15,
          color:
              (random.nextDouble() > 0.5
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
      points.add(
        Offset(
          cos(angle) * radius * variation,
          sin(angle) * radius * variation,
        ),
      );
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y * 0.4,
          ),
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
      final peakHeight =
          size.y * heightFactor * (0.5 + random.nextDouble() * 0.5);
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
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
          start: Vector2(
            centerX + cos(angle) * startDist,
            centerY + sin(angle) * startDist,
          ),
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

  // ============================================
  // NIVEAU 11 - ABYSSES OCEANIQUES
  // ============================================
  void createUnderwaterScene() {
    // Bulles
    for (int i = 0; i < 50; i++) {
      bubbles.add(
        Bubble(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          radius: 2 + random.nextDouble() * 8,
          speed: 30 + random.nextDouble() * 50,
          wobblePhase: random.nextDouble() * 2 * pi,
          wobbleAmount: 10 + random.nextDouble() * 20,
          opacity: 0.3 + random.nextDouble() * 0.4,
        ),
      );
    }

    // Algues au sol
    for (int i = 0; i < 25; i++) {
      final colors = [
        const Color(0xFF228B22),
        const Color(0xFF2E8B57),
        const Color(0xFF3CB371),
        const Color(0xFF006400),
        const Color(0xFF008B8B),
      ];
      seaweeds.add(
        Seaweed(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 60 + random.nextDouble() * 120,
          swayPhase: random.nextDouble() * 2 * pi,
          color: colors[random.nextInt(colors.length)],
          segments: 5 + random.nextInt(4),
        ),
      );
    }

    // Coraux
    for (int i = 0; i < 15; i++) {
      final colors = [
        const Color(0xFFFF6B6B), // Rouge corail
        const Color(0xFFFF8C42), // Orange
        const Color(0xFFFFD93D), // Jaune
        const Color(0xFF6BCB77), // Vert
        const Color(0xFF4D96FF), // Bleu
        const Color(0xFFFF6FB5), // Rose
      ];
      corals.add(
        CoralReef(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - random.nextDouble() * 30,
          ),
          width: 30 + random.nextDouble() * 60,
          height: 40 + random.nextDouble() * 80,
          color: colors[random.nextInt(colors.length)],
          type: random.nextInt(4),
        ),
      );
    }

    // Creatures marines
    final creatureColors = [
      const Color(0xFFFFD700), // Poisson jaune
      const Color(0xFFFF6347), // Poisson rouge
      const Color(0xFF00CED1), // Poisson turquoise
      const Color(0xFFFF69B4), // Meduse rose
      const Color(0xFF9370DB), // Meduse violette
      const Color(0xFF4169E1), // Raie bleue
      const Color(0xFF708090), // Dauphin gris
      const Color(0xFF556B2F), // Tortue verte
    ];

    for (int i = 0; i < 12; i++) {
      final type = random.nextInt(5);
      seaCreatures.add(
        SeaCreature(
          position: Vector2(
            random.nextDouble() * size.x * 2,
            50 + random.nextDouble() * (size.y - 150),
          ),
          speed: 20 + random.nextDouble() * 60,
          type: type,
          animPhase: random.nextDouble() * 2 * pi,
          size: 20 + random.nextDouble() * 40,
          facingLeft: random.nextBool(),
          color: creatureColors[random.nextInt(creatureColors.length)],
        ),
      );
    }

    // Particules lumineuses (plancton)
    for (int i = 0; i < 40; i++) {
      stars.add(
        Star(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          speed: 5 + random.nextDouble() * 15,
          size: 1 + random.nextDouble() * 2,
          brightness: 0.3 + random.nextDouble() * 0.5,
          color: const Color(0xFF00FFFF).withOpacity(0.7),
          layer: 0,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 12 - TEMPETE DEVASTATRICE
  // ============================================
  void createStormScene() {
    // Nuages d'orage
    for (int i = 0; i < 8; i++) {
      stormClouds.add(
        StormCloud(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            random.nextDouble() * size.y * 0.4,
          ),
          width: 150 + random.nextDouble() * 250,
          height: 60 + random.nextDouble() * 100,
          speed: 40 + random.nextDouble() * 60,
          darkness: 0.5 + random.nextDouble() * 0.4,
        ),
      );
    }

    // Pluie intense
    for (int i = 0; i < 300; i++) {
      rainDrops.add(
        RainDrop(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            random.nextDouble() * size.y,
          ),
          speed: 600 + random.nextDouble() * 400,
          length: 15 + random.nextDouble() * 25,
          angle: 0.2 + random.nextDouble() * 0.1, // Incline par le vent
        ),
      );
    }

    // Debris volants
    for (int i = 0; i < 20; i++) {
      debris.add(
        Debris(
          position: Vector2(
            size.x + random.nextDouble() * 200,
            random.nextDouble() * size.y,
          ),
          size: 5 + random.nextDouble() * 15,
          speedX: -200 - random.nextDouble() * 300,
          speedY: -50 + random.nextDouble() * 100,
          rotation: random.nextDouble() * 2 * pi,
          rotationSpeed: (random.nextDouble() - 0.5) * 10,
          type: random.nextInt(3),
        ),
      );
    }

    // Eclairs (initialisation)
    for (int i = 0; i < 3; i++) {
      lightnings.add(
        Lightning(
          points: [],
          timer: random.nextDouble() * 5,
          duration: 0.2,
          brightness: 0,
          active: false,
        ),
      );
    }

    // Tornade en arriere-plan
    tornado = Tornado(
      position: Vector2(size.x * 0.75, size.y * 0.6),
      width: 80,
      height: size.y * 0.8,
      rotation: 0,
      swayPhase: 0,
    );

    windStrength = 150;
    windDirection = -0.3;
  }

  // ============================================
  // NIVEAU 13 - METROPOLIS
  // ============================================
  void createCityScene() {
    // Couche arriere - gratte-ciels lointains
    for (int i = 0; i < 15; i++) {
      final height = 150 + random.nextDouble() * 200;
      final width = 40 + random.nextDouble() * 60;
      final windowRows = (height / 20).floor();
      final windowCols = (width / 15).floor();

      buildings.add(
        Building(
          position: Vector2(
            i * 80.0 + random.nextDouble() * 30,
            size.y - height,
          ),
          width: width,
          height: height,
          color: Color.lerp(
            const Color(0xFF1A1A2E),
            const Color(0xFF2D2D44),
            random.nextDouble(),
          )!,
          windowColor: const Color(0xFFFFD700),
          windowRows: windowRows,
          windowCols: windowCols,
          lightsOn: List.generate(
            windowRows * windowCols,
            (_) => random.nextDouble() > 0.4,
          ),
          parallaxSpeed: 15,
          hasAntenna: random.nextDouble() > 0.6,
          hasRooftop: random.nextDouble() > 0.7,
        ),
      );
    }

    // Couche milieu - immeubles moyens
    for (int i = 0; i < 12; i++) {
      final height = 100 + random.nextDouble() * 150;
      final width = 50 + random.nextDouble() * 80;
      final windowRows = (height / 18).floor();
      final windowCols = (width / 14).floor();

      buildings.add(
        Building(
          position: Vector2(
            i * 100.0 + random.nextDouble() * 40,
            size.y - height,
          ),
          width: width,
          height: height,
          color: Color.lerp(
            const Color(0xFF2D2D44),
            const Color(0xFF3D3D5C),
            random.nextDouble(),
          )!,
          windowColor: const Color(0xFFFFFFE0),
          windowRows: windowRows,
          windowCols: windowCols,
          lightsOn: List.generate(
            windowRows * windowCols,
            (_) => random.nextDouble() > 0.3,
          ),
          parallaxSpeed: 35,
          hasAntenna: random.nextDouble() > 0.5,
        ),
      );
    }

    // Couche avant - batiments proches
    for (int i = 0; i < 8; i++) {
      final height = 80 + random.nextDouble() * 120;
      final width = 60 + random.nextDouble() * 100;
      final windowRows = (height / 16).floor();
      final windowCols = (width / 12).floor();

      buildings.add(
        Building(
          position: Vector2(
            i * 150.0 + random.nextDouble() * 50,
            size.y - height,
          ),
          width: width,
          height: height,
          color: Color.lerp(
            const Color(0xFF3D3D5C),
            const Color(0xFF4A4A6A),
            random.nextDouble(),
          )!,
          windowColor: const Color(0xFFFFFFFF),
          windowRows: windowRows,
          windowCols: windowCols,
          lightsOn: List.generate(
            windowRows * windowCols,
            (_) => random.nextDouble() > 0.25,
          ),
          parallaxSpeed: 60,
        ),
      );
    }

    // Lampadaires
    for (int i = 0; i < 10; i++) {
      streetLights.add(
        StreetLight(
          position: Vector2(i * 120.0 + random.nextDouble() * 40, size.y - 5),
          height: 40 + random.nextDouble() * 20,
          isOn: true,
          glowRadius: 30 + random.nextDouble() * 20,
        ),
      );
    }

    // Voitures
    for (int i = 0; i < 6; i++) {
      final carColors = [
        const Color(0xFFFF4444),
        const Color(0xFF4444FF),
        const Color(0xFFFFFFFF),
        const Color(0xFF444444),
        const Color(0xFFFFFF44),
      ];
      cars.add(
        Car(
          position: Vector2(random.nextDouble() * size.x * 2, size.y - 15),
          speed: 80 + random.nextDouble() * 120,
          color: carColors[random.nextInt(carColors.length)],
          headlightsOn: true,
          width: 30 + random.nextDouble() * 20,
        ),
      );
    }

    // Etoiles/avions dans le ciel
    for (int i = 0; i < 20; i++) {
      stars.add(
        Star(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y * 0.3,
          ),
          speed: 2 + random.nextDouble() * 5,
          size: 1 + random.nextDouble() * 1.5,
          brightness: 0.3 + random.nextDouble() * 0.4,
          color: Colors.white,
          layer: 0,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 14 - INVASION EXTRATERRESTRE
  // ============================================
  void createAlienScene() {
    // Portail alien en arriere-plan
    alienPortal = AlienPortal(
      position: Vector2(size.x * 0.8, size.y * 0.3),
      radius: 100,
      rotation: 0,
      colors: [
        const Color(0xFF32CD32),
        const Color(0xFF00FF00),
        const Color(0xFF9ACD32),
        const Color(0xFF00FA9A),
      ],
    );

    // OVNIs
    for (int i = 0; i < 5; i++) {
      final lightColors = [
        const Color(0xFF32CD32),
        const Color(0xFFFFD700),
        const Color(0xFFFF4500),
        const Color(0xFF00FFFF),
      ];
      ufos.add(
        Ufo(
          position: Vector2(
            size.x + random.nextDouble() * 300,
            30 + random.nextDouble() * (size.y * 0.5),
          ),
          radius: 25 + random.nextDouble() * 35,
          speed: 30 + random.nextDouble() * 50,
          hoverPhase: random.nextDouble() * 2 * pi,
          beamOpacity: 0,
          hasBeam: random.nextDouble() > 0.5,
          lightColor: lightColors[random.nextInt(lightColors.length)],
        ),
      );
    }

    // Plantes alien
    for (int i = 0; i < 20; i++) {
      final plantColors = [
        const Color(0xFF9932CC), // Violet
        const Color(0xFF8B008B), // Magenta fonce
        const Color(0xFFFF00FF), // Magenta
        const Color(0xFF4B0082), // Indigo
        const Color(0xFF32CD32), // Vert lime
        const Color(0xFFFF6347), // Rouge alien
      ];
      alienPlants.add(
        AlienPlant(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 40 + random.nextDouble() * 100,
          swayPhase: random.nextDouble() * 2 * pi,
          color: plantColors[random.nextInt(plantColors.length)],
          type: random.nextInt(4),
        ),
      );
    }

    // Rochers flottants
    for (int i = 0; i < 10; i++) {
      floatingRocks.add(
        FloatingRock(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            50 + random.nextDouble() * (size.y - 150),
          ),
          radius: 15 + random.nextDouble() * 40,
          floatPhase: random.nextDouble() * 2 * pi,
          floatAmount: 10 + random.nextDouble() * 20,
          color: Color.lerp(
            const Color(0xFF4A0080),
            const Color(0xFF800040),
            random.nextDouble(),
          )!,
          speed: 15 + random.nextDouble() * 25,
        ),
      );
    }

    // Orbes d'energie
    for (int i = 0; i < 15; i++) {
      final orbColors = [
        const Color(0xFF00FF00),
        const Color(0xFF32CD32),
        const Color(0xFF00FFFF),
        const Color(0xFFFF00FF),
      ];
      energyOrbs.add(
        EnergyOrb(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          radius: 3 + random.nextDouble() * 8,
          pulsePhase: random.nextDouble() * 2 * pi,
          color: orbColors[random.nextInt(orbColors.length)],
          speed: 20 + random.nextDouble() * 40,
        ),
      );
    }

    // Etoiles etranges
    for (int i = 0; i < 60; i++) {
      stars.add(
        Star(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          speed: 10 + random.nextDouble() * 20,
          size: 1 + random.nextDouble() * 2,
          brightness: 0.4 + random.nextDouble() * 0.4,
          color: random.nextDouble() > 0.7
              ? const Color(0xFF32CD32)
              : Colors.white,
          layer: 0,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 15 - MANOIR MAUDIT (Horreur)
  // ============================================
  void createHorrorScene() {
    // Arbres morts
    for (int i = 0; i < 15; i++) {
      deadTrees.add(
        DeadTree(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 100 + random.nextDouble() * 150,
          swayPhase: random.nextDouble() * 2 * pi,
          branches: 3 + random.nextInt(4),
        ),
      );
    }

    // Tombes
    for (int i = 0; i < 12; i++) {
      graves.add(
        GraveTombs(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 10 - random.nextDouble() * 20,
          ),
          width: 20 + random.nextDouble() * 30,
          height: 30 + random.nextDouble() * 50,
          type: random.nextInt(3),
          hasHand: random.nextDouble() > 0.7,
          handPhase: random.nextDouble() * 2 * pi,
        ),
      );
    }

    // Fantomes
    for (int i = 0; i < 8; i++) {
      ghosts.add(
        Ghost(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            50 + random.nextDouble() * (size.y * 0.6),
          ),
          size: 30 + random.nextDouble() * 40,
          speed: 20 + random.nextDouble() * 40,
          floatPhase: random.nextDouble() * 2 * pi,
          opacity: 0.3 + random.nextDouble() * 0.4,
          type: random.nextInt(3),
        ),
      );
    }

    // Chauves-souris
    for (int i = 0; i < 15; i++) {
      bats.add(
        Bat(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            20 + random.nextDouble() * (size.y * 0.4),
          ),
          speed: 100 + random.nextDouble() * 150,
          wingPhase: random.nextDouble() * 2 * pi,
          size: 10 + random.nextDouble() * 15,
        ),
      );
    }

    // Citrouilles
    for (int i = 0; i < 8; i++) {
      pumpkins.add(
        Pumpkin(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 20 - random.nextDouble() * 10,
          ),
          size: 15 + random.nextDouble() * 25,
          glowPhase: random.nextDouble() * 2 * pi,
          isLit: random.nextDouble() > 0.3,
        ),
      );
    }

    // Gouttes de sang (en haut de l'ecran)
    for (int i = 0; i < 20; i++) {
      bloodDrips.add(
        BloodDrip(
          position: Vector2(
            random.nextDouble() * size.x,
            -random.nextDouble() * 50,
          ),
          speed: 50 + random.nextDouble() * 100,
          length: 10 + random.nextDouble() * 30,
        ),
      );
    }

    // Particules de brume
    for (int i = 0; i < 30; i++) {
      stars.add(
        Star(
          position: Vector2(
            random.nextDouble() * size.x,
            size.y * 0.5 + random.nextDouble() * (size.y * 0.5),
          ),
          speed: 10 + random.nextDouble() * 20,
          size: 2 + random.nextDouble() * 4,
          brightness: 0.1 + random.nextDouble() * 0.2,
          color: const Color(0xFF808080),
          layer: 0,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 16 - FORET ENCHANTEE
  // ============================================
  void createForestScene() {
    // Arbres arriere-plan
    for (int i = 0; i < 12; i++) {
      final treeTypes = [0, 1, 2];
      final type = treeTypes[random.nextInt(treeTypes.length)];
      forestTrees.add(
        ForestTree(
          position: Vector2(i * 100.0 + random.nextDouble() * 50, size.y),
          height: 180 + random.nextDouble() * 100,
          width: 40 + random.nextDouble() * 30,
          trunkColor: Color.lerp(
            const Color(0xFF8B4513),
            const Color(0xFF654321),
            random.nextDouble(),
          )!,
          leafColor: Color.lerp(
            const Color(0xFF228B22),
            const Color(0xFF006400),
            random.nextDouble(),
          )!,
          swayPhase: random.nextDouble() * 2 * pi,
          type: type,
          parallaxSpeed: 15,
        ),
      );
    }

    // Arbres milieu
    for (int i = 0; i < 10; i++) {
      forestTrees.add(
        ForestTree(
          position: Vector2(i * 120.0 + random.nextDouble() * 60, size.y),
          height: 120 + random.nextDouble() * 80,
          width: 30 + random.nextDouble() * 25,
          trunkColor: const Color(0xFF8B4513),
          leafColor: Color.lerp(
            const Color(0xFF32CD32),
            const Color(0xFF228B22),
            random.nextDouble(),
          )!,
          swayPhase: random.nextDouble() * 2 * pi,
          type: random.nextInt(3),
          parallaxSpeed: 35,
        ),
      );
    }

    // Arbres avant
    for (int i = 0; i < 6; i++) {
      forestTrees.add(
        ForestTree(
          position: Vector2(i * 200.0 + random.nextDouble() * 100, size.y),
          height: 80 + random.nextDouble() * 60,
          width: 25 + random.nextDouble() * 20,
          trunkColor: const Color(0xFFA0522D),
          leafColor: const Color(0xFF3CB371),
          swayPhase: random.nextDouble() * 2 * pi,
          type: random.nextInt(3),
          parallaxSpeed: 60,
        ),
      );
    }

    // Champignons
    for (int i = 0; i < 15; i++) {
      final capColors = [
        const Color(0xFFFF6B6B),
        const Color(0xFFFFE66D),
        const Color(0xFF4ECDC4),
        const Color(0xFFFF8C42),
        const Color(0xFF9B59B6),
      ];
      mushrooms.add(
        Mushroom(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 5 - random.nextDouble() * 15,
          ),
          size: 8 + random.nextDouble() * 15,
          capColor: capColors[random.nextInt(capColors.length)],
          isGlowing: random.nextDouble() > 0.5,
          glowPhase: random.nextDouble() * 2 * pi,
        ),
      );
    }

    // Fleurs
    for (int i = 0; i < 20; i++) {
      final petalColors = [
        const Color(0xFFFF69B4),
        const Color(0xFFFFD700),
        const Color(0xFF87CEEB),
        const Color(0xFFDDA0DD),
        const Color(0xFFFF6347),
      ];
      flowers.add(
        Flower(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 5 - random.nextDouble() * 10,
          ),
          size: 5 + random.nextDouble() * 10,
          petalColor: petalColors[random.nextInt(petalColors.length)],
          swayPhase: random.nextDouble() * 2 * pi,
        ),
      );
    }

    // Lucioles
    for (int i = 0; i < 25; i++) {
      fireflies.add(
        Firefly(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          speed: 15 + random.nextDouble() * 25,
          glowPhase: random.nextDouble() * 2 * pi,
          wanderAngle: random.nextDouble() * 2 * pi,
          brightness: 0.5 + random.nextDouble() * 0.5,
        ),
      );
    }

    // Animaux de la foret
    final animalTypes = [0, 1, 2, 3]; // lapin, cerf, renard, hibou
    for (int i = 0; i < 6; i++) {
      forestAnimals.add(
        ForestAnimal(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 30 - random.nextDouble() * 50,
          ),
          speed: 20 + random.nextDouble() * 40,
          type: animalTypes[random.nextInt(animalTypes.length)],
          animPhase: random.nextDouble() * 2 * pi,
          size: 20 + random.nextDouble() * 30,
          facingLeft: random.nextBool(),
        ),
      );
    }

    // Feuilles qui tombent
    for (int i = 0; i < 30; i++) {
      final leafColors = [
        const Color(0xFF228B22),
        const Color(0xFF32CD32),
        const Color(0xFFFFD700),
        const Color(0xFFFF8C00),
        const Color(0xFFFF6347),
      ];
      fallingLeaves.add(
        FallingLeaf(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y,
          ),
          speed: 20 + random.nextDouble() * 40,
          swayPhase: random.nextDouble() * 2 * pi,
          rotation: random.nextDouble() * 2 * pi,
          color: leafColors[random.nextInt(leafColors.length)],
          size: 5 + random.nextDouble() * 10,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 17 - ROYAUME DU DRAGON (Medieval)
  // ============================================
  void createMedievalScene() {
    // Chateau en arriere-plan
    castles.add(
      Castle(
        position: Vector2(size.x * 0.6, size.y - 250),
        width: 300,
        height: 250,
        towers: 4,
        stoneColor: const Color(0xFF696969),
        hasBanner: true,
        bannerColor: const Color(0xFFB22222),
        parallaxSpeed: 10,
      ),
    );

    // Petit chateau
    castles.add(
      Castle(
        position: Vector2(size.x * 0.2, size.y - 150),
        width: 150,
        height: 150,
        towers: 2,
        stoneColor: const Color(0xFF808080),
        hasBanner: true,
        bannerColor: const Color(0xFF4169E1),
        parallaxSpeed: 20,
      ),
    );

    // Dragon principal
    dragons.add(
      Dragon(
        position: Vector2(size.x * 0.7, size.y * 0.25),
        size: 80,
        wingPhase: 0,
        floatPhase: 0,
        bodyColor: const Color(0xFF8B0000),
        isBreathingFire: true,
        firePhase: 0,
      ),
    );

    // Petit dragon
    dragons.add(
      Dragon(
        position: Vector2(size.x + 100, size.y * 0.4),
        size: 50,
        wingPhase: random.nextDouble() * 2 * pi,
        floatPhase: random.nextDouble() * 2 * pi,
        bodyColor: const Color(0xFF006400),
        isBreathingFire: false,
      ),
    );

    // Drapeaux
    for (int i = 0; i < 8; i++) {
      final flagColors = [
        const Color(0xFFB22222),
        const Color(0xFF4169E1),
        const Color(0xFFFFD700),
        const Color(0xFF228B22),
      ];
      medievalFlags.add(
        MedievalFlag(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            size.y - 60 - random.nextDouble() * 40,
          ),
          height: 40 + random.nextDouble() * 30,
          wavePhase: random.nextDouble() * 2 * pi,
          color: flagColors[random.nextInt(flagColors.length)],
        ),
      );
    }

    // Chevaliers
    for (int i = 0; i < 5; i++) {
      final armorColors = [
        const Color(0xFFC0C0C0),
        const Color(0xFFFFD700),
        const Color(0xFF4A4A4A),
      ];
      knights.add(
        Knight(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y - 25),
          size: 25 + random.nextDouble() * 10,
          walkPhase: random.nextDouble() * 2 * pi,
          facingLeft: random.nextBool(),
          armorColor: armorColors[random.nextInt(armorColors.length)],
        ),
      );
    }

    // Fleches en vol
    for (int i = 0; i < 10; i++) {
      arrows.add(
        Arrow(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y * 0.6,
          ),
          speed: 200 + random.nextDouble() * 150,
          angle: -0.3 + random.nextDouble() * 0.6,
        ),
      );
    }

    // Etoiles/ciel
    for (int i = 0; i < 40; i++) {
      stars.add(
        Star(
          position: Vector2(
            random.nextDouble() * size.x,
            random.nextDouble() * size.y * 0.4,
          ),
          speed: 5 + random.nextDouble() * 10,
          size: 1 + random.nextDouble() * 1.5,
          brightness: 0.3 + random.nextDouble() * 0.4,
          color: Colors.white,
          layer: 0,
        ),
      );
    }
  }

  // ============================================
  // NIVEAU 18 - ERE JURASSIQUE (Dinosaures/Volcan)
  // ============================================
  void createDinosaurScene() {
    // Volcan en arriere-plan
    volcano = Volcano(
      position: Vector2(size.x * 0.75, size.y),
      width: 250,
      height: 300,
      isErupting: true,
      eruptionPhase: 0,
      lavaParticles: [],
      smokePhase: 0,
    );

    // Coulees de lave
    lavaFlows.add(
      LavaFlow(
        start: Vector2(size.x * 0.75, size.y - 280),
        end: Vector2(size.x * 0.6, size.y),
        width: 30,
        flowPhase: 0,
      ),
    );
    lavaFlows.add(
      LavaFlow(
        start: Vector2(size.x * 0.75, size.y - 280),
        end: Vector2(size.x * 0.9, size.y),
        width: 25,
        flowPhase: random.nextDouble() * 2 * pi,
      ),
    );

    // Palmiers
    for (int i = 0; i < 10; i++) {
      palmTrees.add(
        PalmTree(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 80 + random.nextDouble() * 60,
          swayPhase: random.nextDouble() * 2 * pi,
        ),
      );
    }

    // Fougeres
    for (int i = 0; i < 20; i++) {
      final fernColors = [
        const Color(0xFF228B22),
        const Color(0xFF2E8B57),
        const Color(0xFF3CB371),
      ];
      ferns.add(
        Fern(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y),
          height: 20 + random.nextDouble() * 40,
          swayPhase: random.nextDouble() * 2 * pi,
          color: fernColors[random.nextInt(fernColors.length)],
        ),
      );
    }

    // Dinosaures
    // T-Rex
    dinosaurs.add(
      Dinosaur(
        position: Vector2(size.x + 50, size.y - 60),
        size: 80,
        type: 0,
        animPhase: 0,
        facingLeft: true,
        color: const Color(0xFF556B2F),
        speed: 30,
      ),
    );

    // Pterodactyles
    for (int i = 0; i < 4; i++) {
      dinosaurs.add(
        Dinosaur(
          position: Vector2(
            random.nextDouble() * size.x * 1.5,
            30 + random.nextDouble() * (size.y * 0.3),
          ),
          size: 30 + random.nextDouble() * 20,
          type: 1,
          animPhase: random.nextDouble() * 2 * pi,
          facingLeft: random.nextBool(),
          color: const Color(0xFF8B4513),
          speed: 60 + random.nextDouble() * 40,
        ),
      );
    }

    // Triceratops
    dinosaurs.add(
      Dinosaur(
        position: Vector2(size.x * 0.3, size.y - 40),
        size: 60,
        type: 2,
        animPhase: random.nextDouble() * 2 * pi,
        facingLeft: false,
        color: const Color(0xFF696969),
        speed: 20,
      ),
    );

    // Velociraptors
    for (int i = 0; i < 3; i++) {
      dinosaurs.add(
        Dinosaur(
          position: Vector2(random.nextDouble() * size.x * 1.5, size.y - 25),
          size: 25 + random.nextDouble() * 15,
          type: 3,
          animPhase: random.nextDouble() * 2 * pi,
          facingLeft: random.nextBool(),
          color: Color.lerp(
            const Color(0xFF8B4513),
            const Color(0xFF556B2F),
            random.nextDouble(),
          )!,
          speed: 80 + random.nextDouble() * 60,
        ),
      );
    }

    // Brontosaure en arriere-plan
    dinosaurs.add(
      Dinosaur(
        position: Vector2(size.x * 0.15, size.y - 100),
        size: 120,
        type: 4,
        animPhase: 0,
        facingLeft: false,
        color: const Color(0xFF6B8E23),
        speed: 10,
      ),
    );

    // Oeufs de dinosaures
    for (int i = 0; i < 6; i++) {
      eggs.add(
        Egg(
          position: Vector2(random.nextDouble() * size.x * 1.2, size.y - 10),
          size: 10 + random.nextDouble() * 8,
          color: Color.lerp(
            const Color(0xFFFFFACD),
            const Color(0xFFDEB887),
            random.nextDouble(),
          )!,
          isCracking: random.nextDouble() > 0.7,
          crackPhase: random.nextDouble() * 2 * pi,
        ),
      );
    }
  }
}
