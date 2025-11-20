import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

class FireworkParticleExample extends FlameGame with TapCallbacks {
  @override
  FutureOr<void> onLoad() {}

  @override
  void onTapUp(TapUpEvent event) {
    super.onTapUp(event);

    add(ParticleGenerator.createParticleEngine(position: event.localPosition));
  }
}

class ParticleGenerator {

    static final paints = [
    Colors.amber,
    Colors.amberAccent,
    Colors.red,
    Colors.redAccent,
    Colors.yellow,
    Colors.yellowAccent,
    // Adds a nice "lense" tint
    // to overall effect
    Colors.blue,
  ].map((color) => Paint()..color = color).toList();
  // random number generator
  static final Random rnd = Random();

  ///Create engine particels
  static ParticleSystemComponent createParticleEngine({
    required Vector2 position,
  }) {
    return ParticleSystemComponent(
      position: position,
      particle: Particle.generate(
        count: 30,
        lifespan: 1.5,
        generator: (i) {
          final initialSpeed = randomVector()..scale(500);
          final deceleration = initialSpeed * -1;
          final gravity = Vector2(0, 10);

          return AcceleratedParticle(
            speed: initialSpeed,
            acceleration: deceleration + gravity,
            child: ComputedParticle(
              renderer: (canvas, particle) {
                final paint = getRandomListElement(paints);
                // Override the color to dynamically update opacity
                paint.color = paint.color.withValues(alpha: 1 - particle.progress);
                //print("<particle progress> ${particle.progress}");
                //print("<particle paint> ${paint.toString()}");

                canvas.drawCircle(
                  Offset.zero,
                  // Closer to the end of lifespan particles
                  // will turn into larger glaring circles
                  rnd.nextDouble() * particle.progress > .8
                      ? rnd.nextDouble() * (50 * particle.progress)
                      : 2 + (3 * particle.progress),
                  paint,
                );
              },
            ),
          );
        },
      ),
    );
  }

  static T getRandomListElement<T>(List<T> list) {
    return list[rnd.nextInt(list.length)];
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
