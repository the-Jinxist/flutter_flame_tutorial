import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flame/particles.dart';

/// A generic position threshold test function which
/// returns a [bool] when called.
///
/// It accepts a [thresholdPosition] which specifies the position
/// to test against and [currPosition] which is the position we
/// are testing.
/// It returns true if the [currPosition] has moved beyond the specified
/// [thresholdPosition] position
typedef TestPositionThreshold = bool Function(
    Vector2 thresholdPosition, Vector2 currPosition);

/// Custom version of the AcceleratedParticle class. This extension
/// allows to monitor the position of the particle and based on the threshold
/// test the particle is 'removed' from the update/render cycle to
/// simulate particle termination.
///
/// This class is used to basically test the position and if the position of
/// the particle is less than the original position then the particle is
/// removed from the game-loop.
class CustomAcceleratedParticle extends AcceleratedParticle {
  Vector2? originPosition;
  TestPositionThreshold removeParticleTest;
  CustomAcceleratedParticle(
      {required child,
      Vector2? acceleration,
      Vector2? speed,
      required this.originPosition,
      double? lifespan,
      required this.removeParticleTest}): 
        super(
            child: child,
            acceleration: acceleration,
            speed: speed,
            lifespan: lifespan);

  @override
  void update(double dt) {
    //print('<CustomAcceleratedParticle> <update> position: $position');
    if (!removeParticleTest(originPosition!, position)) {
      super.update(dt);
    } else {
      // do nothing
    }
  }

  @override
  void render(Canvas canvas) {
    if (!removeParticleTest(originPosition!, position)) {
      super.render(canvas);
    } else {
      // do nothing
    }
  }
}
