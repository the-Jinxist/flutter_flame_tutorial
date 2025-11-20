import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/collisions.dart';

import 'package:flutter/material.dart';
import 'package:flutter_flame/case_study_3_sounds/sounds.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/mock_asteroids.dart';

class Bullet extends RectangleComponent
    with HasGameReference, CollisionCallbacks {
  Vector2 velocity;

  Bullet(Vector2 position, this.velocity)
    : super(position: position, size: Vector2.all(4)) {
    add(RectangleHitbox());
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is MockAsteroids) {
      removeFromParent();
    }
  }

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    velocity = velocity..scaleTo(150);
    Sounds.playSwooshSound();
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    canvas.drawRect(size.toRect(), Paint()..color = Colors.white);
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.add((velocity * dt));
  }
}
