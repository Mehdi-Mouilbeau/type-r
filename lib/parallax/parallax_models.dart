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