import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/sprite.dart';

import '../rtype_game.dart';
import 'bullet.dart';
import 'enemy_bullet.dart';
import 'power_up.dart';

class Player extends SpriteComponent
    with HasGameReference<RTypeGame>, CollisionCallbacks {
  static const double shipWidth = 60;
  static const double shipHeight = 40;

  // --- Spritesheet settings (à ajuster si besoin) ---
  static const String spriteSheetFile = 'vaisseaux.png';
  static const int sheetColumns = 4; // <-- si ce n’est pas 4 colonnes, change ici
  static const int sheetRows = 2;     // <-- si ce n’est pas 2 lignes, change ici
  static const int shipIndex = 0;     // 0 = vaisseau en haut à gauche

  double fireRate = 0.15;
  double fireTimer = 0;

  bool isInvincible = false;
  double invincibleTimer = 0;
  double invincibleDuration = 2.0;

  int powerLevel = 1;

  Player()
      : super(
          size: Vector2(shipWidth, shipHeight),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Charge l'image une seule fois
    final image = await game.images.load(spriteSheetFile);

    // Découpe en grille régulière
    final cellW = image.width / sheetColumns;
    final cellH = image.height / sheetRows;

    final sheet = SpriteSheet(
      image: image,
      srcSize: Vector2(cellW, cellH),
    );

    // 0 = haut gauche, 1 = haut 2e, etc.
    sprite = sheet.getSpriteById(shipIndex);

    // Hitbox centrée (anchor center)
    add(
      RectangleHitbox(
        size: Vector2(shipWidth * 0.8, shipHeight * 0.6),
        anchor: Anchor.center,
        position: Vector2(shipWidth / 2, shipHeight / 2),
      ),
    );
  }

  @override
  void onGameResize(Vector2 gameSize) {
    super.onGameResize(gameSize);

    // Position initiale sûre
    if (position == Vector2.zero()) {
      position = Vector2(100, gameSize.y / 2);
    } else {
      _clampToBounds();
    }
  }

  @override
  void render(Canvas canvas) {
    // Flicker quand invincible
    if (isInvincible && (invincibleTimer * 10).toInt() % 2 == 0) {
      return;
    }
    super.render(canvas); // Dessine uniquement le sprite
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Auto fire
    fireTimer += dt;
    if (fireTimer >= fireRate) {
      fireTimer = 0;
      fire();
    }

    // Invincibility timer
    if (isInvincible) {
      invincibleTimer += dt;
      if (invincibleTimer >= invincibleDuration) {
        isInvincible = false;
        invincibleTimer = 0;
      }
    }
  }

  void move(Vector2 delta) {
    position += delta;
    _clampToBounds();
  }

  void _clampToBounds() {
    final g = game.size;
    if (g.x <= 0 || g.y <= 0) return;

    position.x = position.x.clamp(shipWidth / 2, g.x - shipWidth / 2);
    position.y = position.y.clamp(shipHeight / 2, g.y - shipHeight / 2);
  }

  void fire() {
    // Main bullet
    game.add(
      Bullet(
        position: Vector2(position.x + shipWidth / 2, position.y),
      ),
    );

    // Power level bullets
    if (powerLevel >= 2) {
      game.add(
        Bullet(
          position: Vector2(position.x + shipWidth / 2, position.y - 15),
          angle: -0.1,
        ),
      );
      game.add(
        Bullet(
          position: Vector2(position.x + shipWidth / 2, position.y + 15),
          angle: 0.1,
        ),
      );
    }

    if (powerLevel >= 3) {
      game.add(
        Bullet(
          position: Vector2(position.x + shipWidth / 2, position.y - 25),
          angle: -0.2,
        ),
      );
      game.add(
        Bullet(
          position: Vector2(position.x + shipWidth / 2, position.y + 25),
          angle: 0.2,
        ),
      );
    }
  }

  void makeInvincible() {
    isInvincible = true;
    invincibleTimer = 0;
  }

  void powerUp() {
    if (powerLevel < 3) {
      powerLevel++;
    }
  }

  void reset() {
    final g = game.size;
    position = Vector2(100, (g.y > 0) ? g.y / 2 : 0);

    powerLevel = 1;
    isInvincible = false;
    invincibleTimer = 0;

    _clampToBounds();
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (isInvincible) return;

    if (other is EnemyBullet) {
      other.removeFromParent();
      game.playerHit();
    } else if (other is PowerUp) {
      other.removeFromParent();
      powerUp();
    }
  }
}