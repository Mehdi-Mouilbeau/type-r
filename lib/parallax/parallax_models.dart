import 'dart:ui';
import 'package:flame/components.dart';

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
    this.hasTrail = false,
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

class Asteroid {
  Vector2 position;
  double radius;
  double speedX;
  double speedY;
  double rotation;
  double rotationSpeed;
  List<Offset> shape;
  Color color;

  Asteroid({
    required this.position,
    required this.radius,
    required this.speedX,
    required this.speedY,
    required this.rotation,
    required this.rotationSpeed,
    required this.shape,
    required this.color,
  });
}

class Mountain {
  List<Offset> peaks;
  Color color;
  double parallaxSpeed;
  double offsetX;

  Mountain({
    required this.peaks,
    required this.color,
    required this.parallaxSpeed,
    this.offsetX = 0,
  });
}

class Cloud {
  Vector2 position;
  double width;
  double height;
  double speed;
  double opacity;

  Cloud({
    required this.position,
    required this.width,
    required this.height,
    required this.speed,
    required this.opacity,
  });
}

class BlackHoleParticle {
  Vector2 position;
  double angle;
  double distance;
  double speed;
  double size;
  Color color;

  BlackHoleParticle({
    required this.position,
    required this.angle,
    required this.distance,
    required this.speed,
    required this.size,
    required this.color,
  });
}

class Crystal {
  Vector2 position;
  double height;
  double width;
  Color color;
  double shimmerPhase;
  bool isTop;

  Crystal({
    required this.position,
    required this.height,
    required this.width,
    required this.color,
    required this.shimmerPhase,
    required this.isTop,
  });
}

class WarpLine {
  Vector2 start;
  Vector2 end;
  double speed;
  Color color;
  double thickness;

  WarpLine({
    required this.start,
    required this.end,
    required this.speed,
    required this.color,
    required this.thickness,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU SOUS-MARIN
// ============================================
class Bubble {
  Vector2 position;
  double radius;
  double speed;
  double wobblePhase;
  double wobbleAmount;
  double opacity;

  Bubble({
    required this.position,
    required this.radius,
    required this.speed,
    required this.wobblePhase,
    required this.wobbleAmount,
    required this.opacity,
  });
}

class SeaCreature {
  Vector2 position;
  double speed;
  int type; // 0: poisson, 1: meduse, 2: raie, 3: dauphin, 4: tortue
  double animPhase;
  double size;
  bool facingLeft;
  Color color;

  SeaCreature({
    required this.position,
    required this.speed,
    required this.type,
    required this.animPhase,
    required this.size,
    required this.facingLeft,
    required this.color,
  });
}

class Seaweed {
  Vector2 position;
  double height;
  double swayPhase;
  Color color;
  int segments;

  Seaweed({
    required this.position,
    required this.height,
    required this.swayPhase,
    required this.color,
    required this.segments,
  });
}

class CoralReef {
  Vector2 position;
  double width;
  double height;
  Color color;
  int type; // Differentes formes de coraux

  CoralReef({
    required this.position,
    required this.width,
    required this.height,
    required this.color,
    required this.type,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU TEMPETE
// ============================================
class RainDrop {
  Vector2 position;
  double speed;
  double length;
  double angle;

  RainDrop({
    required this.position,
    required this.speed,
    required this.length,
    required this.angle,
  });
}

class Lightning {
  List<Offset> points;
  double timer;
  double duration;
  double brightness;
  bool active;

  Lightning({
    required this.points,
    required this.timer,
    required this.duration,
    required this.brightness,
    required this.active,
  });
}

class StormCloud {
  Vector2 position;
  double width;
  double height;
  double speed;
  double darkness;

  StormCloud({
    required this.position,
    required this.width,
    required this.height,
    required this.speed,
    required this.darkness,
  });
}

class Debris {
  Vector2 position;
  double size;
  double speedX;
  double speedY;
  double rotation;
  double rotationSpeed;
  int type; // 0: feuille, 1: branche, 2: papier

  Debris({
    required this.position,
    required this.size,
    required this.speedX,
    required this.speedY,
    required this.rotation,
    required this.rotationSpeed,
    required this.type,
  });
}

class Tornado {
  Vector2 position;
  double width;
  double height;
  double rotation;
  double swayPhase;

  Tornado({
    required this.position,
    required this.width,
    required this.height,
    required this.rotation,
    required this.swayPhase,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU VILLE
// ============================================
class Building {
  Vector2 position;
  double width;
  double height;
  Color color;
  Color windowColor;
  int windowRows;
  int windowCols;
  List<bool> lightsOn; // Quelles fenetres sont allumees
  double parallaxSpeed;
  bool hasAntenna;
  bool hasRooftop; // Toit special (reservoir, heliport, etc.)

  Building({
    required this.position,
    required this.width,
    required this.height,
    required this.color,
    required this.windowColor,
    required this.windowRows,
    required this.windowCols,
    required this.lightsOn,
    required this.parallaxSpeed,
    this.hasAntenna = false,
    this.hasRooftop = false,
  });
}

class Car {
  Vector2 position;
  double speed;
  Color color;
  bool headlightsOn;
  double width;

  Car({
    required this.position,
    required this.speed,
    required this.color,
    required this.headlightsOn,
    required this.width,
  });
}

class StreetLight {
  Vector2 position;
  double height;
  bool isOn;
  double glowRadius;

  StreetLight({
    required this.position,
    required this.height,
    required this.isOn,
    required this.glowRadius,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU ALIENS
// ============================================
class Ufo {
  Vector2 position;
  double radius;
  double speed;
  double hoverPhase;
  double beamOpacity;
  bool hasBeam;
  Color lightColor;

  Ufo({
    required this.position,
    required this.radius,
    required this.speed,
    required this.hoverPhase,
    required this.beamOpacity,
    required this.hasBeam,
    required this.lightColor,
  });
}

class AlienPlant {
  Vector2 position;
  double height;
  double swayPhase;
  Color color;
  int type; // Differents types de plantes alien

  AlienPlant({
    required this.position,
    required this.height,
    required this.swayPhase,
    required this.color,
    required this.type,
  });
}

class FloatingRock {
  Vector2 position;
  double radius;
  double floatPhase;
  double floatAmount;
  Color color;
  double speed;

  FloatingRock({
    required this.position,
    required this.radius,
    required this.floatPhase,
    required this.floatAmount,
    required this.color,
    required this.speed,
  });
}

class EnergyOrb {
  Vector2 position;
  double radius;
  double pulsePhase;
  Color color;
  double speed;

  EnergyOrb({
    required this.position,
    required this.radius,
    required this.pulsePhase,
    required this.color,
    required this.speed,
  });
}

class AlienPortal {
  Vector2 position;
  double radius;
  double rotation;
  List<Color> colors;

  AlienPortal({
    required this.position,
    required this.radius,
    required this.rotation,
    required this.colors,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU HORREUR
// ============================================
class Ghost {
  Vector2 position;
  double size;
  double speed;
  double floatPhase;
  double opacity;
  int type; // 0: fantome classique, 1: esprit, 2: ombre

  Ghost({
    required this.position,
    required this.size,
    required this.speed,
    required this.floatPhase,
    required this.opacity,
    required this.type,
  });
}

class GraveTombs {
  Vector2 position;
  double width;
  double height;
  int type; // 0: croix, 1: pierre tombale, 2: mausolee
  bool hasHand; // Main qui sort
  double handPhase;

  GraveTombs({
    required this.position,
    required this.width,
    required this.height,
    required this.type,
    this.hasHand = false,
    this.handPhase = 0,
  });
}

class DeadTree {
  Vector2 position;
  double height;
  double swayPhase;
  int branches;

  DeadTree({
    required this.position,
    required this.height,
    required this.swayPhase,
    required this.branches,
  });
}

class Bat {
  Vector2 position;
  double speed;
  double wingPhase;
  double size;

  Bat({
    required this.position,
    required this.speed,
    required this.wingPhase,
    required this.size,
  });
}

class Pumpkin {
  Vector2 position;
  double size;
  double glowPhase;
  bool isLit;

  Pumpkin({
    required this.position,
    required this.size,
    required this.glowPhase,
    required this.isLit,
  });
}

class BloodDrip {
  Vector2 position;
  double speed;
  double length;

  BloodDrip({
    required this.position,
    required this.speed,
    required this.length,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU FORET
// ============================================
class ForestTree {
  Vector2 position;
  double height;
  double width;
  Color trunkColor;
  Color leafColor;
  double swayPhase;
  int type; // 0: chene, 1: sapin, 2: bouleau
  double parallaxSpeed;

  ForestTree({
    required this.position,
    required this.height,
    required this.width,
    required this.trunkColor,
    required this.leafColor,
    required this.swayPhase,
    required this.type,
    required this.parallaxSpeed,
  });
}

class Mushroom {
  Vector2 position;
  double size;
  Color capColor;
  bool isGlowing;
  double glowPhase;

  Mushroom({
    required this.position,
    required this.size,
    required this.capColor,
    required this.isGlowing,
    required this.glowPhase,
  });
}

class Firefly {
  Vector2 position;
  double speed;
  double glowPhase;
  double wanderAngle;
  double brightness;

  Firefly({
    required this.position,
    required this.speed,
    required this.glowPhase,
    required this.wanderAngle,
    required this.brightness,
  });
}

class ForestAnimal {
  Vector2 position;
  double speed;
  int type; // 0: lapin, 1: cerf, 2: renard, 3: hibou
  double animPhase;
  double size;
  bool facingLeft;

  ForestAnimal({
    required this.position,
    required this.speed,
    required this.type,
    required this.animPhase,
    required this.size,
    required this.facingLeft,
  });
}

class FallingLeaf {
  Vector2 position;
  double speed;
  double swayPhase;
  double rotation;
  Color color;
  double size;

  FallingLeaf({
    required this.position,
    required this.speed,
    required this.swayPhase,
    required this.rotation,
    required this.color,
    required this.size,
  });
}

class Flower {
  Vector2 position;
  double size;
  Color petalColor;
  double swayPhase;

  Flower({
    required this.position,
    required this.size,
    required this.petalColor,
    required this.swayPhase,
  });
}

// ============================================
// CLASSES POUR LE NIVEAU MEDIEVAL
// ============================================
class Castle {
  Vector2 position;
  double width;
  double height;
  int towers;
  Color stoneColor;
  bool hasBanner;
  Color bannerColor;
  double parallaxSpeed;

  Castle({
    required this.position,
    required this.width,
    required this.height,
    required this.towers,
    required this.stoneColor,
    this.hasBanner = false,
    this.bannerColor = const Color(0xFFB22222),
    required this.parallaxSpeed,
  });
}

class Dragon {
  Vector2 position;
  double size;
  double wingPhase;
  double floatPhase;
  Color bodyColor;
  bool isBreathingFire;
  double firePhase;

  Dragon({
    required this.position,
    required this.size,
    required this.wingPhase,
    required this.floatPhase,
    required this.bodyColor,
    this.isBreathingFire = false,
    this.firePhase = 0,
  });
}

class MedievalFlag {
  Vector2 position;
  double height;
  double wavePhase;
  Color color;

  MedievalFlag({
    required this.position,
    required this.height,
    required this.wavePhase,
    required this.color,
  });
}

class Knight {
  Vector2 position;
  double size;
  double walkPhase;
  bool facingLeft;
  Color armorColor;

  Knight({
    required this.position,
    required this.size,
    required this.walkPhase,
    required this.facingLeft,
    required this.armorColor,
  });
}

class FireParticle {
  Vector2 position;
  double speed;
  double size;
  double lifetime;
  double maxLifetime;
  Color color;

  FireParticle({
    required this.position,
    required this.speed,
    required this.size,
    required this.lifetime,
    required this.maxLifetime,
    required this.color,
  });
}

class Arrow {
  Vector2 position;
  double speed;
  double angle;

  Arrow({required this.position, required this.speed, required this.angle});
}

// ============================================
// CLASSES POUR LE NIVEAU DINOSAURES
// ============================================
class Volcano {
  Vector2 position;
  double width;
  double height;
  bool isErupting;
  double eruptionPhase;
  List<LavaParticle> lavaParticles;
  double smokePhase;

  Volcano({
    required this.position,
    required this.width,
    required this.height,
    this.isErupting = true,
    this.eruptionPhase = 0,
    required this.lavaParticles,
    this.smokePhase = 0,
  });
}

class LavaParticle {
  Vector2 position;
  Vector2 velocity;
  double size;
  double lifetime;
  Color color;

  LavaParticle({
    required this.position,
    required this.velocity,
    required this.size,
    required this.lifetime,
    required this.color,
  });
}

class Dinosaur {
  Vector2 position;
  double size;
  int
  type; // 0: T-Rex, 1: Pterodactyle, 2: Triceratops, 3: Velociraptor, 4: Brontosaure
  double animPhase;
  bool facingLeft;
  Color color;
  double speed;

  Dinosaur({
    required this.position,
    required this.size,
    required this.type,
    required this.animPhase,
    required this.facingLeft,
    required this.color,
    required this.speed,
  });
}

class PalmTree {
  Vector2 position;
  double height;
  double swayPhase;

  PalmTree({
    required this.position,
    required this.height,
    required this.swayPhase,
  });
}

class LavaFlow {
  Vector2 start;
  Vector2 end;
  double width;
  double flowPhase;

  LavaFlow({
    required this.start,
    required this.end,
    required this.width,
    required this.flowPhase,
  });
}

class Fern {
  Vector2 position;
  double height;
  double swayPhase;
  Color color;

  Fern({
    required this.position,
    required this.height,
    required this.swayPhase,
    required this.color,
  });
}

class Egg {
  Vector2 position;
  double size;
  Color color;
  bool isCracking;
  double crackPhase;

  Egg({
    required this.position,
    required this.size,
    required this.color,
    this.isCracking = false,
    this.crackPhase = 0,
  });
}
