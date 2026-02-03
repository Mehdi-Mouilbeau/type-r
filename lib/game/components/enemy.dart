import 'dart:math';
import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

import '../rtype_game.dart';
import 'bullet.dart';
import 'enemy_bullet.dart';
import 'explosion.dart';

class Enemy extends SpriteComponent
    with HasGameReference<RTypeGame>, CollisionCallbacks {
  final int type;

  double circleRadius = 0;
  double circleSpeed = 0;
  double baseY = 0;

  // ===== NIVEAU / DIFFICULTÉ =====
  final double speedMultiplier;
  final double fireRateMultiplier;
  final List<Color> levelColors;

  late double speed;
  late int health;
  late int scoreValue;

  double fireTimer = 0;
  late double fireRate;

  double movementPhase = 0;
  final Random random = Random();

  static const String spriteEnemySheet = 'enemy.png';

  Enemy({
    required this.type,
    required Vector2 position,
    this.speedMultiplier = 1.0,
    this.fireRateMultiplier = 1.0,
    this.levelColors = const [Color(0xFF00FFFF), Color(0xFF0080FF)],
  }) : super(position: position, size: Vector2(50, 40), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    if (type == 1) {
      circleRadius =
          40 +
          random.nextDouble() *
              30; // taille du cercle que j'ajuste selon l'ecran
      circleSpeed = 3 + random.nextDouble() * 2; // vitesse de rotation
      baseY = position.y; // centre du cercle
    }

    // =====================================================
    // STATS PAR TYPE
    // =====================================================
    switch (type) {
      case 0: // Basic
        speed = 100 * speedMultiplier;
        health = 1;
        scoreValue = 100;
        fireRate = 3.0 / fireRateMultiplier;
        size = Vector2(50, 40);
        break;

      case 1: // Fast
        speed = 200 * speedMultiplier;
        health = 1;
        scoreValue = 150;
        fireRate = 2.0 / fireRateMultiplier;
        size = Vector2(40, 30);
        break;

      case 2: // Tank
        speed = 60 * speedMultiplier;
        health = 3;
        scoreValue = 300;
        fireRate = 1.5 / fireRateMultiplier;
        size = Vector2(60, 50);
        break;

      default:
        speed = 100 * speedMultiplier;
        health = 1;
        scoreValue = 100;
        fireRate = 3.0 / fireRateMultiplier;
        size = Vector2(50, 40);
    }

    // =====================================================
    // SPRITE (spritesheet)
    // =====================================================
    final image = await game.images.load(spriteEnemySheet);

    final cellW = image.width / 3.0;
    final cellH = image.height / 4.0;

    final col = type.clamp(0, 2);
    const row = 0;

    sprite = Sprite(
      image,
      srcPosition: Vector2(cellW * col, cellH * row),
      srcSize: Vector2(cellW, cellH),
    );

    
    // =====================================================
    // MOUVEMENT
    // =====================================================
    movementPhase = random.nextDouble() * pi * 2;

    // =====================================================
    // HITBOX (propre, centrée)
    // =====================================================
    add(
      RectangleHitbox.relative(
        Vector2(0.8, 0.6),
        parentSize: size,
        anchor: Anchor.center,
        position: size / 2,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    movementPhase += dt * 2;
    position.x -= speed * dt;

    switch (type) {
      case 0:
        position.y += sin(movementPhase) * 50 * dt;
        break;
      case 1:
        movementPhase += circleSpeed * dt;

        position.y = baseY + sin(movementPhase) * circleRadius;
        position.x += cos(movementPhase) * 20 * dt;
        break;
      case 2:
        position.y += sin(movementPhase * 0.5) * 30 * dt;
        break;
    }

    position.y = position.y.clamp(size.y / 2, game.size.y - size.y / 2);

    fireTimer += dt;
    if (fireTimer >= fireRate && position.x < game.size.x - 50) {
      fireTimer = 0;
      fire();
    }

    if (position.x < -size.x) {
      game.onEnemyDestroyed();
      removeFromParent();
    }
  }

  void fire() {
    game.add(
      EnemyBullet(position: Vector2(position.x - size.x / 2, position.y)),
    );
  }

  void hit() {
    health--;
    if (health <= 0) {
      destroy();
    }
  }

  void destroy() {
    game.add(Explosion(position: position.clone()));
    game.addScore(scoreValue);
    game.onEnemyDestroyed();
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
