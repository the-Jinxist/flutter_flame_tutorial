import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

class ParticleSystemExample001 extends FlameGame with PanDetector {
  @override
  FutureOr<void> onLoad() {
    return super.onLoad();
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    super.onPanUpdate(info);


    add(ParticleGenerator.createParticleEngine(info.eventPosition.global));
  }
}

class ParticleGenerator {
  static final Random _random = Random();

  static ParticleSystemComponent createParticleEngine(Vector2 position) {
    return ParticleSystemComponent(
      
      particle: AcceleratedParticle(
        lifespan: .5,
        position: position,
        speed: Vector2(
          _random.nextDouble() * 200 - 100,
          max(_random.nextDouble(), 0.1) * 100,
        ),
        child: CircleParticle(
          radius: 2.0,
          //Random color between yellow and red
          paint: Paint()
            ..color = Color.lerp(
              Colors.yellow,
              Colors.red,
              _random.nextDouble(),
            )!,
        ),
      ),
    );
  }
}
