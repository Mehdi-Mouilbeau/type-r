import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:rtype/game/audio_manager.dart';
import 'package:rtype/parallax/parallax_background_component.dart';
import 'dart:math';

import 'components/player.dart';
import 'components/enemy.dart';
import 'components/boss.dart';
import 'components/power_up.dart';
import 'level_manager.dart';

class RTypeGame extends FlameGame
    with PanDetector, TapDetector, HasCollisionDetection {
  final String playerName;
  final VoidCallback onReturnToLobby;
  final void Function(int nextLevel)? onLevelComplete;

  // ===== PLAYER =====
  late Player player;

  // ===== GAME STATE =====
  int score = 0;
  int lives = 5;
  bool isGameOver = false;
  bool isVictory = false;
  bool isFinalVictory = false;

  // ===== LEVEL =====
  int currentLevelIndex;
  late LevelConfig levelConfig;

  // ===== WAVES =====
  int currentWave = 0;
  double waveTimer = 0;
  double waveDelay = 3.0;
  bool waveInProgress = false;
  int enemiesInWave = 0;
  int enemiesDefeated = 0;
  bool bossSpawned = false;
  bool bossDefeated = false;

  final Random random = Random();

  // ===== UI (nullable = SAFE) =====
  TextComponent? scoreText;
  TextComponent? livesText;
  TextComponent? waveText;
  TextComponent? playerNameText;
  TextComponent? levelNameText;
  TextComponent? pauseHintText;

  RTypeGame({
    required this.playerName,
    required this.onReturnToLobby,
    this.onLevelComplete,
    this.currentLevelIndex = 0,
  }) {
    levelConfig = LevelManager.getLevel(currentLevelIndex);
  }

  // ======================================================
  // LOAD
  // ======================================================
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    pauseEngine();
    overlays.add('Cutscene');
    AudioManager.playStageMusic(currentLevelIndex);

    // Background selon le niveau
    add(ParallaxBackgroundComponent(levelType: levelConfig.type));

    // Player
    player = Player();
    add(player);

    // ===== UI (SANS position ici) =====
    levelNameText = TextComponent(
      text: levelConfig.name,
      anchor: Anchor.topCenter,
      textRenderer: TextPaint(
        style: TextStyle(
          color: levelConfig.primaryColor,
          fontSize: 18,
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    add(levelNameText!);

    playerNameText = TextComponent(
      text: 'Pilote: $playerName',
      anchor: Anchor.topCenter,
      textRenderer: TextPaint(
        style: TextStyle(
          color: levelConfig.primaryColor.withOpacity(0.7),
          fontSize: 14,
          fontFamily: 'monospace',
        ),
      ),
    );
    add(playerNameText!);

    scoreText = TextComponent(
      text: 'Score: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: 'monospace',
        ),
      ),
    );
    add(scoreText!);

    livesText = TextComponent(
      text: 'Vies: $lives',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: 'monospace',
        ),
      ),
    );
    add(livesText!);

    waveText = TextComponent(
      text: 'Vague: 1/${levelConfig.totalWaves}',
      textRenderer: TextPaint(
        style: TextStyle(
          color: levelConfig.primaryColor,
          fontSize: 20,
          fontFamily: 'monospace',
        ),
      ),
    );
    add(waveText!);

    pauseHintText = TextComponent(
      text: '[TAP] Pause',
      textRenderer: TextPaint(
        style: TextStyle(
          color: Colors.white.withOpacity(0.5),
          fontSize: 12,
          fontFamily: 'monospace',
        ),
      ),
    );
    add(pauseHintText!);
  }

  // ======================================================
  // RESIZE (POSITIONS ICI)
  // ======================================================
  @override
  void onGameResize(Vector2 canvasSize) {
    super.onGameResize(canvasSize);
    if (scoreText == null) return;

    scoreText!.position = Vector2(10, 10);
    livesText!.position = Vector2(10, 35);

    levelNameText!.position = Vector2(canvasSize.x / 2, 8);
    playerNameText!.position = Vector2(canvasSize.x / 2, 30);

    waveText!.position = Vector2(canvasSize.x - 170, 10);
    pauseHintText!.position = Vector2(canvasSize.x - 100, canvasSize.y - 30);
  }

  // ======================================================
  // UPDATE
  // ======================================================
  @override
  void update(double dt) {
    super.update(dt);
    if (overlays.isActive('Cutscene')) return;
    if (isGameOver || isVictory) return;

    if (!waveInProgress && !bossSpawned) {
      waveTimer += dt;
      if (waveTimer >= waveDelay) {
        waveTimer = 0;
        if (currentWave < levelConfig.totalWaves) {
          startWave();
        } else {
          spawnBoss();
        }
      }
    }

    if (waveInProgress && enemiesDefeated >= enemiesInWave) {
      waveInProgress = false;
      currentWave++;
      waveText?.text = 'Vague: ${currentWave + 1}/${levelConfig.totalWaves}';
    }

    if (bossDefeated && !isVictory) {
      victory();
    }

    scoreText?.text = 'Score: $score';
    livesText?.text = 'Vies: $lives';
  }

  // ======================================================
  // GAME LOGIC
  // ======================================================
  void startWave() {
    waveInProgress = true;
    enemiesInWave = 6 + currentWave * 3;
    enemiesDefeated = 0;

    if (currentWave == levelConfig.totalWaves - 1) {
      // grosse vague avant boss
    }

    for (int i = 0; i < enemiesInWave; i++) {
      Future.delayed(Duration(milliseconds: i * 500), () {
        if (!isGameOver && !isVictory && isMounted) {
          spawnEnemy();
        }
      });
    }

    if (random.nextDouble() < 0.3) {
      spawnPowerUp();
    }
  }

  void spawnEnemy() {
    final yPos = 50 + random.nextDouble() * (size.y - 100);

    add(
      Enemy(
        type: random.nextInt(3),
        position: Vector2(size.x + 50, yPos),
        speedMultiplier: levelConfig.enemySpeedMultiplier,
        fireRateMultiplier: levelConfig.enemyFireRateMultiplier,
        levelColors: [levelConfig.primaryColor, levelConfig.secondaryColor],
      ),
    );
  }

  void spawnBoss() {
    bossSpawned = true;
    waveText?.text = 'BOSS!';

    add(
      Boss(
        position: Vector2(size.x + 100, size.y / 2),
        health: levelConfig.bossHealth,
        levelColors: [levelConfig.primaryColor, levelConfig.secondaryColor],
      ),
    );
  }

  void spawnPowerUp() {
    final yPos = 50 + random.nextDouble() * (size.y - 100);
    add(PowerUp(position: Vector2(size.x + 50, yPos)));
  }

  void addScore(int points) => score += points;
  void onEnemyDestroyed() => enemiesDefeated++;

  void onBossDestroyed() {
    bossDefeated = true;
    addScore(5000 * (currentLevelIndex + 1));
  }

  void playerHit() {
    lives--;
    if (lives <= 0) {
      gameOver();
    } else {
      player.makeInvincible();
    }
  }

  void gameOver() {
    isGameOver = true;
    overlays.add('GameOver');
  }

  bool hasNextLevel() {
    return currentLevelIndex + 1 < LevelManager.totalLevels;
  }

  void victory() {
    isVictory = true;

    if (!hasNextLevel()) {
      isFinalVictory = true;
      overlays.add('FinalVictory');
      overlays.add('Credits');
    } else {
      overlays.add('Victory');
    }
  }

  // ======================================================
  // INPUT
  // ======================================================
  @override
  void onPanUpdate(DragUpdateInfo info) {
    final delta = info.delta.global;
    final zoom = camera.viewfinder.zoom;
    player.move(delta / zoom);
  }

  @override
  void onTapUp(TapUpInfo info) {
    if (info.eventPosition.global.x > size.x * 0.8 &&
        !isGameOver &&
        !isVictory) {
      pauseEngine();
      overlays.add('Pause');
    }
  }
}
