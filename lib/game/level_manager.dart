import 'package:flutter/material.dart';

enum LevelType {
  level1_stars,
  level2_fastStars,
  level3_planets,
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
      totalWaves: 5,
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
      totalWaves: 6,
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
      totalWaves: 7,
      enemySpeedMultiplier: 1.5,
      enemyFireRateMultiplier: 0.7,
      bossHealth: 100,
      primaryColor: Color(0xFF9932CC),
      secondaryColor: Color(0xFF00CED1),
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