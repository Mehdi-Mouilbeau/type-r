import 'package:flutter/material.dart';

enum LevelType {
  level1_stars,
  level2_fastStars,
  level3_planets,
  level4_greenTurquoise,
  level5_asteroids,
  level6_flashingRainbow,
  level7_mountains,
  level8_blackHole,
  level9_crystalCave,
  level10_warpSpeed,
}

class LevelConfig {
  final LevelType type;
  final String name;
  final int totalWaves;
  final double enemySpeedMultiplier;
  final double enemyFireRateMultiplier;
  final int bossHealth;
  final Color primaryColor;
  final Color secondaryColor;

  const LevelConfig({
    required this.type,
    required this.name,
    required this.totalWaves,
    this.enemySpeedMultiplier = 1.0,
    this.enemyFireRateMultiplier = 1.0,
    this.bossHealth = 50,
    this.primaryColor = const Color(0xFF00FFFF),
    this.secondaryColor = const Color(0xFF0080FF),
  });
}

class LevelManager {
  static const List<LevelConfig> levels = [
    // Niveau 1 - Espace profond (etoiles lentes, bleu/blanc)
    LevelConfig(
      type: LevelType.level1_stars,
      name: 'SECTEUR ALPHA',
      totalWaves: 6,
      enemySpeedMultiplier: 1.0,
      enemyFireRateMultiplier: 1.0,
      bossHealth: 50,
      primaryColor: Color(0xFF00FFFF),
      secondaryColor: Color(0xFF0080FF),
    ),

    // Niveau 2 - Zone de turbulence (etoiles rapides jaune/rouge)
    LevelConfig(
      type: LevelType.level2_fastStars,
      name: 'NEBULEUSE INFERNALE',
      totalWaves: 7,
      enemySpeedMultiplier: 1.3,
      enemyFireRateMultiplier: 0.8,
      bossHealth: 70,
      primaryColor: Color(0xFFFFD700),
      secondaryColor: Color(0xFFFF4500),
    ),

    // Niveau 3 - Champ de planetes
    LevelConfig(
      type: LevelType.level3_planets,
      name: 'CEINTURE ASTEROIDES',
      totalWaves: 8,
      enemySpeedMultiplier: 1.5,
      enemyFireRateMultiplier: 0.7,
      bossHealth: 100,
      primaryColor: Color(0xFF9932CC),
      secondaryColor: Color(0xFF00CED1),
    ),
    // Niveau 4 - Etoiles vertes/turquoises
    LevelConfig(
      type: LevelType.level4_greenTurquoise,
      name: 'FORET COSMIQUE',
      totalWaves: 6,
      enemySpeedMultiplier: 1.4,
      enemyFireRateMultiplier: 0.85,
      bossHealth: 80,
      primaryColor: Color(0xFF00FF7F),
      secondaryColor: Color(0xFF40E0D0),
    ),

    // Niveau 5 - Asteroides
    LevelConfig(
      type: LevelType.level5_asteroids,
      name: 'CHAMP DE DEBRIS',
      totalWaves: 7,
      enemySpeedMultiplier: 1.5,
      enemyFireRateMultiplier: 0.75,
      bossHealth: 90,
      primaryColor: Color(0xFF8B4513),
      secondaryColor: Color(0xFFA0522D),
    ),

    // Niveau 6 - Rainbow Flash
    LevelConfig(
      type: LevelType.level6_flashingRainbow,
      name: 'DIMENSION INSTABLE',
      totalWaves: 7,
      enemySpeedMultiplier: 1.6,
      enemyFireRateMultiplier: 0.7,
      bossHealth: 100,
      primaryColor: Color(0xFFFF1493),
      secondaryColor: Color(0xFF00BFFF),
    ),

    // Niveau 7 - Montagnes et nuages
    LevelConfig(
      type: LevelType.level7_mountains,
      name: 'PLANETE TERRA',
      totalWaves: 8,
      enemySpeedMultiplier: 1.7,
      enemyFireRateMultiplier: 0.65,
      bossHealth: 110,
      primaryColor: Color(0xFF228B22),
      secondaryColor: Color(0xFF87CEEB),
    ),

    // Niveau 8 - Trou noir (imagination)
    LevelConfig(
      type: LevelType.level8_blackHole,
      name: 'HORIZON DES EVENEMENTS',
      totalWaves: 8,
      enemySpeedMultiplier: 1.8,
      enemyFireRateMultiplier: 0.6,
      bossHealth: 130,
      primaryColor: Color(0xFF9400D3),
      secondaryColor: Color(0xFF4B0082),
    ),

    // Niveau 9 - Grotte de cristaux (imagination)
    LevelConfig(
      type: LevelType.level9_crystalCave,
      name: 'CAVERNE CRISTALLINE',
      totalWaves: 9,
      enemySpeedMultiplier: 1.9,
      enemyFireRateMultiplier: 0.55,
      bossHealth: 150,
      primaryColor: Color(0xFF00CED1),
      secondaryColor: Color(0xFFE0FFFF),
    ),

    // Niveau 10 - Vitesse lumiere (imagination)
    LevelConfig(
      type: LevelType.level10_warpSpeed,
      name: 'SAUT HYPERESPACE',
      totalWaves: 10,
      enemySpeedMultiplier: 2.0,
      enemyFireRateMultiplier: 0.5,
      bossHealth: 200,
      primaryColor: Color(0xFFFFFFFF),
      secondaryColor: Color(0xFF00FFFF),
    ),
  ];

  static LevelConfig getLevel(int index) {
    if (index < 0 || index >= levels.length) {
      return levels[0];
    }
    return levels[index];
  }

  static int get totalLevels => levels.length;
}
