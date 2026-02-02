import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../rtype_game.dart';
import 'bullet.dart';
import 'enemy_bullet.dart';
import 'explosion.dart';

class Boss extends SpriteComponent
    with HasGameReference<RTypeGame>, CollisionCallbacks {
  // ===== NOUVEAU (niveau) =====
  final List<Color> levelColors;

  int health;
  late int maxHealth;

  double fireTimer = 0;
  double patternTimer = 0;
  int attackPattern = 0;

  double movementPhase = 0;
  double targetY = 0;

  bool entering = true;
  final Random random = Random();

  // === BOSS SPRITE SHEET ===
  static const String bossSpriteFile = 'boss.png';
  static const int sheetColumns = 2;
  static const int sheetRows = 3;

  // 👉 1er boss, 1ère ligne
  static const int bossCol = 0;
  static const int bossRow = 0;

  Boss({
    required Vector2 position,
    int health = 50,
    this.levelColors = const [Color(0xFF00FFFF), Color(0xFF0080FF)],
  })  : health = health,
        super(
          position: position,
          size: Vector2(220, 140),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    maxHealth = health;

    // targetY dépend de la taille du jeu -> OK ici
    targetY = game.size.y / 2;

    // --- Chargement du sprite ---
    final image = await game.images.load(bossSpriteFile);
    final cellW = image.width / sheetColumns;
    final cellH = image.height / sheetRows;

    sprite = Sprite(
      image,
      srcPosition: Vector2(cellW * bossCol, cellH * bossRow),
      srcSize: Vector2(cellW, cellH),
    );

    // (Optionnel) petite teinte niveau
    paint = Paint()
      ..colorFilter = ColorFilter.mode(
        levelColors.first.withOpacity(0.18),
        BlendMode.modulate,
      );

    // --- Hitbox centrée et fiable ---
    add(
      RectangleHitbox.relative(
        Vector2(0.75, 0.6),
        parentSize: size,
        anchor: Anchor.center,
        position: size / 2,
      ),
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // --- Barre de vie ---
    final hpRatio = (health / maxHealth).clamp(0.0, 1.0);

    final bgPaint = Paint()..color = Colors.black.withOpacity(0.6);
    canvas.drawRect(
      Rect.fromLTWH(-size.x / 2, -size.y / 2 - 16, size.x, 10),
      bgPaint,
    );

    final barBgPaint = Paint()..color = Colors.red.withOpacity(0.9);
    canvas.drawRect(
      Rect.fromLTWH(-size.x / 2, -size.y / 2 - 14, size.x, 8),
      barBgPaint,
    );

    final hpColor = levelColors.isNotEmpty ? levelColors.first : Colors.green;
    final barHpPaint = Paint()..color = hpColor;
    canvas.drawRect(
      Rect.fromLTWH(-size.x / 2, -size.y / 2 - 14, size.x * hpRatio, 8),
      barHpPaint,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    movementPhase += dt;

    // --- Entrée depuis la droite ---
    if (entering) {
      position.x -= 120 * dt;

      final targetX = game.size.x - size.x / 2 - 20;
      if (position.x <= targetX) {
        position.x = targetX;
        entering = false;
      }
      return;
    }

    // --- Mouvement vertical ---
    position.y += (targetY - position.y) * 2 * dt;
    position.y = position.y.clamp(size.y / 2, game.size.y - size.y / 2);

    // --- Changement de pattern ---
    patternTimer += dt;
    if (patternTimer >= 5.0) {
      patternTimer = 0;
      attackPattern = (attackPattern + 1) % 3;
      targetY = random.nextDouble() * (game.size.y - size.y) + size.y / 2;
    }

    // --- Tir ---
    fireTimer += dt;
    switch (attackPattern) {
      case 0:
        if (fireTimer >= 0.5) {
          fireTimer = 0;
          spreadShot();
        }
        break;
      case 1:
        if (fireTimer >= 0.15) {
          fireTimer = 0;
          rapidFire();
        }
        break;
      case 2:
        if (fireTimer >= 0.3) {
          fireTimer = 0;
          aimedShot();
        }
        break;
    }
  }

  void spreadShot() {
    for (int i = -2; i <= 2; i++) {
      game.add(
        EnemyBullet(
          position: Vector2(position.x - size.x / 2, position.y + i * 18),
        ),
      );
    }
  }

  void rapidFire() {
    game.add(
      EnemyBullet(
        position: Vector2(
          position.x - size.x / 2,
          position.y + random.nextDouble() * 40 - 20,
        ),
      ),
    );
  }

  void aimedShot() {
    game.add(
      EnemyBullet(
        position: Vector2(position.x - size.x / 2, position.y),
      ),
    );
  }

  void hit() {
    health--;
    if (health <= 0) destroy();
  }

  void destroy() {
    for (int i = 0; i < 10; i++) {
      final offset = Vector2(
        random.nextDouble() * size.x - size.x / 2,
        random.nextDouble() * size.y - size.y / 2,
      );

      Future.delayed(Duration(milliseconds: i * 120), () {
        if (!isMounted) return;
        game.add(
          Explosion(
            position: position + offset,
            isLarge: true,
          ),
        );
      });
    }

    game.onBossDestroyed();
    removeFromParent();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is Bullet) {
      other.removeFromParent();
      hit();
    }
  }
}