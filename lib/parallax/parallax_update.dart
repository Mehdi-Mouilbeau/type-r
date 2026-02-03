import 'dart:math';
import 'dart:ui';

import 'package:flame/game.dart';
import 'package:rtype/game/level_manager.dart';
import 'package:rtype/parallax/parallax_models.dart';

import 'parallax_background_component.dart';

extension ParallaxUpdate on ParallaxBackgroundComponent {
  List<Offset> _generateLightningPoints() {
    
    final points = <Offset>[];
    final startX = random.nextDouble() * size.x * 0.8 + size.x * 0.1;
    var x = startX;
    var y = 0.0;

    points.add(Offset(x, y));

    while (y < size.y * 0.7) {
      x += (random.nextDouble() - 0.5) * 60;
      y += 20 + random.nextDouble() * 40;
      points.add(Offset(x, y));
    }

    return points;
  }

  void updateParallax(double dt) {
    if (!initialized) return;

    // Stars
    for (final star in stars) {
      star.position.x -= star.speed * dt;
      if (star.position.x < -10) {
        star.position.x = size.x + 10;
        star.position.y = random.nextDouble() * size.y;
      }
    }

    // Nebulas
    for (final nebula in nebulas) {
      nebula.position.x -= nebula.speed * dt;
      if (nebula.position.x < -nebula.radius) {
        nebula.position.x = size.x + nebula.radius;
        nebula.position.y = random.nextDouble() * size.y;
      }
    }

    // Planets
    for (final planet in planets) {
      planet.position.x -= planet.speed * dt;
      if (planet.position.x < -planet.radius * 3) {
        planet.position.x =
            size.x + planet.radius * 3 + random.nextDouble() * 200;
        planet.position.y = 50 + random.nextDouble() * (size.y - 100);
      }
    }

    // Level 5: Asteroids
    for (final a in asteroids) {
      a.position.x += a.speedX * dt;
      a.position.y += a.speedY * dt;
      a.rotation += a.rotationSpeed * dt;

      if (a.position.y > size.y + a.radius * 2) {
        a.position.x = random.nextDouble() * (size.x + 200) - 100;
        a.position.y = -a.radius - random.nextDouble() * 100;
        a.speedX = -30 + random.nextDouble() * 60;
        a.speedY = 80 + random.nextDouble() * 120;
      }
    }

    // Level 6: Rainbow flash
    if (levelType == LevelType.level6_flashingRainbow) {
      rainbowPhase += dt * 3;
      flashTimer += dt;

      if (flashTimer > 0.3) {
        flashTimer = 0;
        final rainbowColors = [
          const Color(0xFFFF0000),
          const Color(0xFFFF7F00),
          const Color(0xFFFFFF00),
          const Color(0xFF00FF00),
          const Color(0xFF0000FF),
          const Color(0xFF4B0082),
          const Color(0xFF9400D3),
          const Color(0xFFFF1493),
          const Color(0xFF00FFFF),
        ];
        currentFlashColor = rainbowColors[random.nextInt(rainbowColors.length)];
      }
    }

    // Level 7: Mountains
    for (final m in mountains) {
      m.offsetX += m.parallaxSpeed * dt;
    }

    // Level 7: Clouds
    for (final c in clouds) {
      c.position.x -= c.speed * dt;
      if (c.position.x < -c.width) {
        c.position.x = size.x + c.width;
        c.position.y = 20 + random.nextDouble() * (size.y * 0.4);
      }
    }

    // Level 8: Black hole
    if (levelType == LevelType.level8_blackHole && blackHoleCenter != null) {
      blackHoleRotation += dt * 0.5;

      for (final p in bhParticles) {
        p.angle += p.speed * dt;
        p.distance -= dt * 20;

        if (p.distance < 30) {
          p.distance = 200 + random.nextDouble() * 250;
          p.angle = random.nextDouble() * 2 * pi;
        }

        p.position.x = blackHoleCenter!.x + cos(p.angle) * p.distance;
        p.position.y = blackHoleCenter!.y + sin(p.angle) * p.distance * 0.4;
      }
    }

    // Level 9: Crystals
    for (final c in crystals) {
      c.shimmerPhase += dt * 2;
      c.position.x -= 30 * dt;

      if (c.position.x < -c.width) {
        c.position.x = size.x + c.width + random.nextDouble() * 100;
      }
    }

    // Level 10: Warp lines
    if (levelType == LevelType.level10_warpSpeed) {
      final centerX = size.x / 2;
      final centerY = size.y / 2;

      for (final line in warpLines) {
        final angle = atan2(line.start.y - centerY, line.start.x - centerX);
        final sp = line.speed * dt;

        line.start.x += cos(angle) * sp * 0.5;
        line.start.y += sin(angle) * sp * 0.5;
        line.end.x += cos(angle) * sp;
        line.end.y += sin(angle) * sp;

        final dx = line.end.x - centerX;
        final dy = line.end.y - centerY;
        final dist = sqrt(dx * dx + dy * dy);

        if (dist > size.x) {
          final newAngle = random.nextDouble() * 2 * pi;
          final startDist = 10 + random.nextDouble() * 50;
          final length = 100 + random.nextDouble() * 300;

          line.start.x = centerX + cos(newAngle) * startDist;
          line.start.y = centerY + sin(newAngle) * startDist;
          line.end.x = centerX + cos(newAngle) * (startDist + length);
          line.end.y = centerY + sin(newAngle) * (startDist + length);
        }
      }
    }
    // Mettre a jour la scene sous-marine (niveau 11)
    if (levelType == LevelType.level11_underwater) {
      waterWavePhase += dt * 1.5;

      // Bulles
      for (final bubble in bubbles) {
        bubble.position.y -= bubble.speed * dt;
        bubble.position.x += sin(bubble.wobblePhase) * bubble.wobbleAmount * dt;
        bubble.wobblePhase += dt * 3;

        if (bubble.position.y < -bubble.radius) {
          bubble.position.y = size.y + bubble.radius;
          bubble.position.x = random.nextDouble() * size.x;
        }
      }

      // Algues
      for (final seaweed in seaweeds) {
        seaweed.swayPhase += dt * 2;
        seaweed.position.x -= 20 * dt;
        if (seaweed.position.x < -50) {
          seaweed.position.x = size.x + 50 + random.nextDouble() * 100;
        }
      }

      // Coraux
      for (final coral in corals) {
        coral.position.x -= 15 * dt;
        if (coral.position.x < -coral.width) {
          coral.position.x = size.x + coral.width + random.nextDouble() * 100;
        }
      }

      // Creatures marines
      for (final creature in seaCreatures) {
        creature.animPhase += dt * 5;
        final direction = creature.facingLeft ? -1 : 1;
        creature.position.x += direction * creature.speed * dt;

        // Mouvement ondulant vertical
        creature.position.y += sin(creature.animPhase) * 20 * dt;

        // Recycler
        if ((creature.facingLeft && creature.position.x < -creature.size) ||
            (!creature.facingLeft &&
                creature.position.x > size.x + creature.size)) {
          creature.position.x = creature.facingLeft
              ? size.x + creature.size
              : -creature.size;
          creature.position.y = 50 + random.nextDouble() * (size.y - 150);
          creature.facingLeft = random.nextBool();
        }
      }
    }

    // Mettre a jour la scene de tempete (niveau 12)
    if (levelType == LevelType.level12_storm) {
      // Pluie
      for (final drop in rainDrops) {
        drop.position.x -= windStrength * dt;
        drop.position.y += drop.speed * dt;

        if (drop.position.y > size.y || drop.position.x < -50) {
          drop.position.x = random.nextDouble() * size.x * 1.5;
          drop.position.y = -drop.length;
        }
      }

      // Nuages
      for (final cloud in stormClouds) {
        cloud.position.x -= cloud.speed * dt;
        if (cloud.position.x < -cloud.width) {
          cloud.position.x = size.x + cloud.width;
        }
      }

      // Debris
      for (final d in debris) {
        d.position.x += d.speedX * dt;
        d.position.y += d.speedY * dt;
        d.rotation += d.rotationSpeed * dt;
        d.speedY += 50 * dt; // Gravite

        if (d.position.x < -50 || d.position.y > size.y + 50) {
          d.position.x = size.x + random.nextDouble() * 100;
          d.position.y = random.nextDouble() * size.y * 0.5;
          d.speedX = -200 - random.nextDouble() * 300;
          d.speedY = -50 + random.nextDouble() * 100;
        }
      }

      // Eclairs
      for (final lightning in lightnings) {
        lightning.timer += dt;

        if (!lightning.active &&
            lightning.timer > 3 + random.nextDouble() * 4) {
          // Declencher un eclair
          lightning.active = true;
          lightning.timer = 0;
          lightning.brightness = 1.0;
          lightning.points = _generateLightningPoints();
          stormFlashOpacity = 0.8;
        }

        if (lightning.active) {
          lightning.brightness -= dt * 5;
          if (lightning.brightness <= 0) {
            lightning.active = false;
            lightning.brightness = 0;
          }
        }
      }

      // Flash global
      if (stormFlashOpacity > 0) {
        stormFlashOpacity -= dt * 3;
      }

      // Tornade
      if (tornado != null) {
        tornado!.rotation += dt * 3;
        tornado!.swayPhase += dt * 0.5;
        tornado!.position.x = size.x * 0.75 + sin(tornado!.swayPhase) * 30;
      }
    }

    // Mettre a jour la scene de ville (niveau 13)
    if (levelType == LevelType.level13_city) {
      cityLightFlicker += dt * 5;

      // Deplacer les batiments
      for (final building in buildings) {
        building.position.x -= building.parallaxSpeed * dt;

        // Recycler
        if (building.position.x + building.width < -50) {
          building.position.x = size.x + 50 + random.nextDouble() * 100;
          // Regenerer les lumieres
          for (int i = 0; i < building.lightsOn.length; i++) {
            if (random.nextDouble() < 0.1) {
              building.lightsOn[i] = !building.lightsOn[i];
            }
          }
        }
      }

      // Lampadaires
      for (final light in streetLights) {
        light.position.x -= 60 * dt;
        if (light.position.x < -20) {
          light.position.x = size.x + 20;
        }
      }

      // Voitures
      for (final car in cars) {
        car.position.x -= car.speed * dt;
        if (car.position.x + car.width < -50) {
          car.position.x = size.x + 50 + random.nextDouble() * 200;
        }
      }
    }

    // Mettre a jour la scene alien (niveau 14)
    if (levelType == LevelType.level14_aliens) {
      alienAtmospherePhase += dt * 2;

      // Portail
      if (alienPortal != null) {
        alienPortal!.rotation += dt * 0.5;
      }

      // OVNIs
      for (final ufo in ufos) {
        ufo.hoverPhase += dt * 3;
        ufo.position.x -= ufo.speed * dt;

        // Activer/desactiver le rayon
        if (ufo.hasBeam) {
          ufo.beamOpacity = 0.5 + sin(ufo.hoverPhase * 0.5) * 0.3;
        }

        if (ufo.position.x < -ufo.radius * 2) {
          ufo.position.x = size.x + ufo.radius * 2 + random.nextDouble() * 200;
          ufo.position.y = 30 + random.nextDouble() * (size.y * 0.5);
        }
      }

      // Plantes alien
      for (final plant in alienPlants) {
        plant.swayPhase += dt * 2;
        plant.position.x -= 25 * dt;

        if (plant.position.x < -50) {
          plant.position.x = size.x + 50 + random.nextDouble() * 100;
        }
      }

      // Rochers flottants
      for (final rock in floatingRocks) {
        rock.floatPhase += dt * 2;
        rock.position.x -= rock.speed * dt;

        if (rock.position.x < -rock.radius * 2) {
          rock.position.x =
              size.x + rock.radius * 2 + random.nextDouble() * 200;
          rock.position.y = 50 + random.nextDouble() * (size.y - 150);
        }
      }

      // Orbes d'energie
      for (final orb in energyOrbs) {
        orb.pulsePhase += dt * 4;
        orb.position.x -= orb.speed * dt;
        orb.position.y += sin(orb.pulsePhase) * 30 * dt;

        if (orb.position.x < -orb.radius * 2) {
          orb.position.x = size.x + orb.radius * 2;
          orb.position.y = random.nextDouble() * size.y;
        }
      }
    }
      // Mettre a jour la scene horreur (niveau 15)
  if (levelType == LevelType.level15_horror) {
    horrorFlicker = max(0, horrorFlicker - dt * 2);
    if (random.nextDouble() < 0.005) {
      horrorFlicker = 1;
    }
    fogPhase += dt * 0.5;
    
    // Fantomes
    for (final ghost in ghosts) {
      ghost.floatPhase += dt * 2;
      ghost.position.x -= ghost.speed * dt;
      ghost.position.y += sin(ghost.floatPhase) * 20 * dt;
      
      if (ghost.position.x < -ghost.size) {
        ghost.position.x = size.x + ghost.size;
        ghost.position.y = 50 + random.nextDouble() * (size.y * 0.6);
      }
    }
    
    // Chauves-souris
    for (final bat in bats) {
      bat.wingPhase += dt * 15;
      bat.position.x -= bat.speed * dt;
      bat.position.y += sin(bat.wingPhase * 0.5) * 30 * dt;
      
      if (bat.position.x < -bat.size) {
        bat.position.x = size.x + bat.size + random.nextDouble() * 100;
        bat.position.y = 20 + random.nextDouble() * (size.y * 0.4);
      }
    }
    
    // Arbres morts
    for (final tree in deadTrees) {
      tree.swayPhase += dt;
      tree.position.x -= 15 * dt;
      if (tree.position.x < -50) {
        tree.position.x = size.x + 50;
      }
    }
    
    // Tombes
    for (final grave in graves) {
      grave.handPhase += dt * 2;
      grave.position.x -= 15 * dt;
      if (grave.position.x < -grave.width) {
        grave.position.x = size.x + grave.width;
      }
    }
    
    // Citrouilles
    for (final pumpkin in pumpkins) {
      pumpkin.glowPhase += dt * 3;
      pumpkin.position.x -= 15 * dt;
      if (pumpkin.position.x < -pumpkin.size) {
        pumpkin.position.x = size.x + pumpkin.size;
      }
    }
    
    // Gouttes de sang
    for (final drip in bloodDrips) {
      drip.position.y += drip.speed * dt;
      if (drip.position.y > size.y) {
        drip.position.y = -drip.length;
        drip.position.x = random.nextDouble() * size.x;
      }
    }
  }
  
  // Mettre a jour la scene foret (niveau 16)
  if (levelType == LevelType.level16_forest) {
    sunRayPhase += dt;
    
    // Arbres
    for (final tree in forestTrees) {
      tree.swayPhase += dt * 1.5;
      tree.position.x -= tree.parallaxSpeed * dt;
      if (tree.position.x < -tree.width) {
        tree.position.x = size.x + tree.width + random.nextDouble() * 50;
      }
    }
    
    // Champignons
    for (final mushroom in mushrooms) {
      mushroom.glowPhase += dt * 2;
      mushroom.position.x -= 30 * dt;
      if (mushroom.position.x < -mushroom.size) {
        mushroom.position.x = size.x + mushroom.size;
      }
    }
    
    // Fleurs
    for (final flower in flowers) {
      flower.swayPhase += dt * 2;
      flower.position.x -= 30 * dt;
      if (flower.position.x < -flower.size) {
        flower.position.x = size.x + flower.size;
      }
    }
    
    // Lucioles
    for (final firefly in fireflies) {
      firefly.glowPhase += dt * 4;
      firefly.wanderAngle += (random.nextDouble() - 0.5) * 2 * dt;
      firefly.position.x += cos(firefly.wanderAngle) * firefly.speed * dt;
      firefly.position.y += sin(firefly.wanderAngle) * firefly.speed * dt;
      
      // Garder dans les limites
      if (firefly.position.x < 0) firefly.position.x = size.x;
      if (firefly.position.x > size.x) firefly.position.x = 0;
      if (firefly.position.y < 0) firefly.position.y = size.y;
      if (firefly.position.y > size.y) firefly.position.y = 0;
    }
    
    // Animaux
    for (final animal in forestAnimals) {
      animal.animPhase += dt * 3;
      final direction = animal.facingLeft ? -1 : 1;
      animal.position.x += direction * animal.speed * dt;
      
      if ((animal.facingLeft && animal.position.x < -animal.size) ||
          (!animal.facingLeft && animal.position.x > size.x + animal.size)) {
        animal.position.x = animal.facingLeft ? size.x + animal.size : -animal.size;
        animal.facingLeft = random.nextBool();
      }
    }
    
    // Feuilles qui tombent
    for (final leaf in fallingLeaves) {
      leaf.swayPhase += dt * 3;
      leaf.rotation += dt * 2;
      leaf.position.x += sin(leaf.swayPhase) * 30 * dt - 20 * dt;
      leaf.position.y += leaf.speed * dt;
      
      if (leaf.position.y > size.y) {
        leaf.position.y = -leaf.size;
        leaf.position.x = random.nextDouble() * size.x;
      }
    }
  }
  
  // Mettre a jour la scene medieval (niveau 17)
  if (levelType == LevelType.level17_medieval) {
    battlePhase += dt;
    
    // Chateaux
    for (final castle in castles) {
      castle.position.x -= castle.parallaxSpeed * dt;
      if (castle.position.x + castle.width < -50) {
        castle.position.x = size.x + 100;
      }
    }
    
    // Dragons
    for (final dragon in dragons) {
      dragon.wingPhase += dt * 5;
      dragon.floatPhase += dt * 2;
      dragon.firePhase += dt * 3;
      dragon.position.x -= 20 * dt;
      
      if (dragon.position.x < -dragon.size) {
        dragon.position.x = size.x + dragon.size;
        dragon.position.y = 50 + random.nextDouble() * (size.y * 0.4);
      }
    }
    
    // Drapeaux
    for (final flag in medievalFlags) {
      flag.wavePhase += dt * 5;
      flag.position.x -= 25 * dt;
      if (flag.position.x < -30) {
        flag.position.x = size.x + 30;
      }
    }
    
    // Chevaliers
    for (final knight in knights) {
      knight.walkPhase += dt * 5;
      final direction = knight.facingLeft ? -1 : 1;
      knight.position.x += direction * 30 * dt;
      
      if ((knight.facingLeft && knight.position.x < -knight.size) ||
          (!knight.facingLeft && knight.position.x > size.x + knight.size)) {
        knight.position.x = knight.facingLeft ? size.x + knight.size : -knight.size;
        knight.facingLeft = random.nextBool();
      }
    }
    
    // Fleches
    for (final arrow in arrows) {
      arrow.position.x += cos(arrow.angle) * arrow.speed * dt;
      arrow.position.y += sin(arrow.angle) * arrow.speed * dt;
      
      if (arrow.position.x > size.x + 50 || arrow.position.y > size.y) {
        arrow.position.x = random.nextDouble() * size.x * 0.3;
        arrow.position.y = random.nextDouble() * size.y * 0.3;
        arrow.angle = -0.3 + random.nextDouble() * 0.6;
      }
    }
    
    // Particules de feu des dragons
    if (random.nextDouble() < 0.3) {
      for (final dragon in dragons.where((d) => d.isBreathingFire)) {
        final fireColors = [
          const Color(0xFFFFD700),
          const Color(0xFFFF4500),
          const Color(0xFFFF0000),
        ];
        fireParticles.add(FireParticle(
          position: Vector2(
            dragon.position.x - dragon.size * 0.6,
            dragon.position.y + sin(dragon.floatPhase) * 10,
          ),
          speed: 100 + random.nextDouble() * 50,
          size: 3 + random.nextDouble() * 5,
          lifetime: 0,
          maxLifetime: 0.5 + random.nextDouble() * 0.3,
          color: fireColors[random.nextInt(fireColors.length)],
        ));
      }
    }
    
    // Mettre a jour particules de feu
    for (int i = fireParticles.length - 1; i >= 0; i--) {
      final p = fireParticles[i];
      p.lifetime += dt;
      p.position.x -= p.speed * dt;
      p.position.y += (random.nextDouble() - 0.5) * 50 * dt;
      
      if (p.lifetime >= p.maxLifetime) {
        fireParticles.removeAt(i);
      }
    }
  }
  
  // Mettre a jour la scene dinosaures (niveau 18)
  if (levelType == LevelType.level18_dinosaurs) {
    volcanoPhase += dt;
    heatWavePhase += dt * 2;
    
    // Volcan
    if (volcano != null) {
      volcano!.eruptionPhase += dt * 3;
      volcano!.smokePhase += dt;
      
      // Generer particules de lave
      if (volcano!.isErupting && random.nextDouble() < 0.3) {
        volcano!.lavaParticles.add(LavaParticle(
          position: Vector2(volcano!.position.x, volcano!.position.y - volcano!.height),
          velocity: Vector2(
            (random.nextDouble() - 0.5) * 100,
            -150 - random.nextDouble() * 100,
          ),
          size: 3 + random.nextDouble() * 8,
          lifetime: 0,
          color: random.nextDouble() > 0.5 ? const Color(0xFFFF4500) : const Color(0xFFFFD700),
        ));
      }
      
      // Mettre a jour particules
      for (int i = volcano!.lavaParticles.length - 1; i >= 0; i--) {
        final p = volcano!.lavaParticles[i];
        p.lifetime += dt;
        p.position.x += p.velocity.x * dt;
        p.position.y += p.velocity.y * dt;
        p.velocity.y += 200 * dt; // Gravite
        
        if (p.lifetime > 2 || p.position.y > size.y) {
          volcano!.lavaParticles.removeAt(i);
        }
      }
    }
    
    // Coulees de lave
    for (final lava in lavaFlows) {
      lava.flowPhase += dt * 2;
    }
    
    // Palmiers
    for (final palm in palmTrees) {
      palm.swayPhase += dt * 2;
      palm.position.x -= 20 * dt;
      if (palm.position.x < -50) {
        palm.position.x = size.x + 50;
      }
    }
    
    // Fougeres
    for (final fern in ferns) {
      fern.swayPhase += dt * 2;
      fern.position.x -= 25 * dt;
      if (fern.position.x < -fern.height) {
        fern.position.x = size.x + fern.height;
      }
    }
    
    // Oeufs
    for (final egg in eggs) {
      egg.crackPhase += dt * 2;
      egg.position.x -= 20 * dt;
      if (egg.position.x < -egg.size) {
        egg.position.x = size.x + egg.size;
      }
    }
    
    // Dinosaures
    for (final dino in dinosaurs) {
      dino.animPhase += dt * 3;
      
      if (dino.type == 1) { // Pterodactyle - vol
        dino.position.x -= dino.speed * dt;
        dino.position.y += sin(dino.animPhase) * 30 * dt;
      } else {
        final direction = dino.facingLeft ? -1 : 1;
        dino.position.x += direction * dino.speed * dt;
      }
      
      // Recycler
      if (dino.type == 1) {
        if (dino.position.x < -dino.size) {
          dino.position.x = size.x + dino.size;
          dino.position.y = 30 + random.nextDouble() * (size.y * 0.3);
        }
      } else {
        if ((dino.facingLeft && dino.position.x < -dino.size) ||
            (!dino.facingLeft && dino.position.x > size.x + dino.size)) {
          dino.position.x = dino.facingLeft ? size.x + dino.size : -dino.size;
          if (dino.type != 0 && dino.type != 4) { // Pas T-Rex ni Brontosaure
            dino.facingLeft = random.nextBool();
          }
        }
      }
    }
  }
  }
}
