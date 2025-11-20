import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_flame/case_study_7_particles/custom_particle.dart';

class GroundLevelExplosion extends FlameGame
    with TapCallbacks, HasGameReference {
  static const gravity = 130.0;
  static const airFriction = -10.0;

  final TextPaint textPaint = TextPaint(
    style: TextStyle(
      fontSize: 12.0,
      fontFamily: 'Awesome Font',
      color: Colors.white,
    ),
  );

  @override
  void onTapUp(TapUpEvent event) {
    super.onTapUp(event);

    add(ParticleGenerator.createParticleEngine(position: event.localPosition));
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    textPaint.render(
      canvas,
      "objects active: ${children.length}",
      Vector2(50, 50),
    );
  }
}

class ParticleGenerator {
  ///Create engine particels
  static ParticleSystemComponent createParticleEngine({
    required Vector2 position,
  }) {
    final initialPosition = Vector2.copy(position);
    return ParticleSystemComponent(
      position: position,
      particle: Particle.generate(
        count: 25,
        lifespan: 10,
        applyLifespanToChildren: true,
        generator: (i) {
          final initialDirection = randomVectorUpperQuads();
          final initialSpeed = initialDirection..scale(100);

          final deceleration = getDeceleration(position, initialSpeed);

          return CustomAcceleratedParticle(
            speed: initialSpeed,
            originPosition: position,
            acceleration: deceleration,
            removeParticleTest: (thresholdPosition, currPosition) {
              return currPosition.y > initialPosition.y;
            },
            child: CircleParticle(
              paint: Paint()..color = Colors.red,
              radius: 5,
            ),
          );
        },
      ),
    );
  }

  static Vector2 getDeceleration(
    Vector2? originPosition,
    Vector2? initialSpeed,
  ) {
    Vector2 result = Vector2(
      GroundLevelExplosion.airFriction,
      GroundLevelExplosion.gravity,
    );
    if (initialSpeed!.x < originPosition!.x) {
      result.x = -GroundLevelExplosion.airFriction;
    }
    return result;
  }

  static Vector2 randomVectorUpperQuads() {
    Vector2 result;
    final Random rnd = Random();
    double numX = rnd.nextDouble() / 4;
    double numY = -rnd.nextDouble() * 0.75;
    result = Vector2(numX, numY);
    if (rnd.nextBool() == false) {
      result.x *= -1;
    }
    print("Random Vector $numX, $numY");
    return result;
  }

  static Vector2 randomVector() {
    Vector2 result;
    final Random rnd = Random();
    const double min = -0.25;
    const double max = 0.25;
    double numX = min + ((max - min) * rnd.nextDouble());

    final minY = -0.75;
    final maxY = 0;
    double numY = minY + ((maxY - minY) * rnd.nextDouble());

    result = Vector2(numX, numY);
    return result;

    // double randomAngle = rnd.nextDouble() * 2 * pi;

    // result = Vector2(numX * cos(randomAngle), numY * sin(randomAngle));
    // return result;
  }
}
