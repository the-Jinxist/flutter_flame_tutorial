import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

class ExplosionParticleExample extends FlameGame
    with TapCallbacks, HasGameReference {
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

    add(
      ParticleGenerator.createParticleEngine(
        position: event.localPosition,
      ),
    );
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
    return ParticleSystemComponent(
      position: position,
      particle: Particle.generate(
        count: 30,
        lifespan: 3,
        generator: (i) => AcceleratedParticle(
          acceleration: randomVector()..scale(100),
          child: CircleParticle(paint: Paint()..color = Colors.red, radius: 5),
        ),
      ),
    );
  }

  static Vector2 randomVector() {
    Vector2 result;
    final Random rnd = Random();
    const int min = -1;
    const int max = 1;
    double numX = min + ((max - min) * rnd.nextDouble());
    double numY = min + ((max - min) * rnd.nextDouble());

    double randomAngle = rnd.nextDouble() * 2 * pi;

    result = Vector2(numX * cos(randomAngle), numY * sin(randomAngle));
    return result;
  }
}
