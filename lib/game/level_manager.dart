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
  level11_underwater,
  level12_storm,
  level13_city,
  level14_aliens,
  level15_horror,
  level16_forest,
  level17_medieval,
  level18_dinosaurs,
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

    // Niveau 8 - Trou noir 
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

    // Niveau 9 - Grotte de cristaux 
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

    // Niveau 10 - Vitesse lumiere 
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

    // Niveau 11 - Sous l'eau
    LevelConfig(
      type: LevelType.level11_underwater,
      name: 'ABYSSES OCEANIQUES',
      totalWaves: 8,
      enemySpeedMultiplier: 1.6,
      enemyFireRateMultiplier: 0.7,
      bossHealth: 120,
      primaryColor: Color(0xFF00CED1),
      secondaryColor: Color(0xFF20B2AA),
    ),

    // Niveau 12 - Tempete
    LevelConfig(
      type: LevelType.level12_storm,
      name: 'TEMPETE DEVASTATRICE',
      totalWaves: 9,
      enemySpeedMultiplier: 1.8,
      enemyFireRateMultiplier: 0.6,
      bossHealth: 140,
      primaryColor: Color(0xFF4682B4),
      secondaryColor: Color(0xFF708090),
    ),

    // Niveau 13 - Ville
    LevelConfig(
      type: LevelType.level13_city,
      name: 'METROPOLIS',
      totalWaves: 9,
      enemySpeedMultiplier: 1.9,
      enemyFireRateMultiplier: 0.55,
      bossHealth: 160,
      primaryColor: Color(0xFFFFD700),
      secondaryColor: Color(0xFFFF6347),
    ),

    // Niveau 14 - Aliens
    LevelConfig(
      type: LevelType.level14_aliens,
      name: 'INVASION EXTRATERRESTRE',
      totalWaves: 10,
      enemySpeedMultiplier: 2.0,
      enemyFireRateMultiplier: 0.5,
      bossHealth: 200,
      primaryColor: Color(0xFF32CD32),
      secondaryColor: Color(0xFF9ACD32),
    ),
    // Niveau 15 - Horreur
    LevelConfig(
      type: LevelType.level15_horror,
      name: 'MANOIR MAUDIT',
      totalWaves: 9,
      enemySpeedMultiplier: 1.7,
      enemyFireRateMultiplier: 0.65,
      bossHealth: 140,
      primaryColor: Color(0xFF8B0000),
      secondaryColor: Color(0xFF4A0080),
    ),

    // Niveau 16 - Foret
    LevelConfig(
      type: LevelType.level16_forest,
      name: 'FORET ENCHANTEE',
      totalWaves: 8,
      enemySpeedMultiplier: 1.6,
      enemyFireRateMultiplier: 0.7,
      bossHealth: 130,
      primaryColor: Color(0xFF228B22),
      secondaryColor: Color(0xFF8B4513),
    ),

    // Niveau 17 - Medieval
    LevelConfig(
      type: LevelType.level17_medieval,
      name: 'ROYAUME DU DRAGON',
      totalWaves: 10,
      enemySpeedMultiplier: 1.85,
      enemyFireRateMultiplier: 0.55,
      bossHealth: 180,
      primaryColor: Color(0xFFFFD700),
      secondaryColor: Color(0xFFB22222),
    ),

    // Niveau 18 - Dinosaures
    LevelConfig(
      type: LevelType.level18_dinosaurs,
      name: 'ERE JURASSIQUE',
      totalWaves: 10,
      enemySpeedMultiplier: 2.0,
      enemyFireRateMultiplier: 0.5,
      bossHealth: 200,
      primaryColor: Color(0xFFFF4500),
      secondaryColor: Color(0xFF8B4513),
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
