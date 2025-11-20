import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';
import 'package:flame_noise/flame_noise.dart' as fn;
import 'package:flutter_flame/case_study_2_joystick/bullet.dart';
import 'package:flutter_flame/case_study_2_joystick/joystick_player.dart';
import 'package:flutter_flame/case_study_3_sounds/sounds.dart';

class JoyStickExample extends FlameGame with DragCallbacks, TapDetector {
  late final JoystickPlayer player;
  //
  // The actual Joystick component
  late final JoystickComponent joystick;

  final _parallaxImages = [
    ParallaxImageData('small_stars.png'),
    ParallaxImageData('big_stars.png'),
  ];

  final TextPaint textPaint = TextPaint(
    style: TextStyle(
      fontSize: 12.0,
      fontFamily: 'Awesome Font',
      color: Colors.white,
    ),
  );

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    await Sounds.initializeSounds();
    joystick = JoystickComponent(
      margin: EdgeInsets.only(left: 20, bottom: 20),
      knob: CircleComponent(
        radius: 30,
        paint: Paint()..color = Colors.blue.withValues(alpha: 0.7),
      ),
      background: CircleComponent(
        radius: 70,
        paint: Paint()..color = Colors.blue.withValues(alpha: 0.3),
      ),
    );

    player = JoystickPlayer(joystick);

     final parallax = await loadParallax(
      _parallaxImages,
      baseVelocity: Vector2(0.0, 5),
      velocityMultiplierDelta: Vector2(1.0, 1.8),
      repeat: ImageRepeat.repeat
    );

    final component = ParallaxComponent(parallax: parallax);

    add(component);
    add(player);
    add(joystick);

    Sounds.startBackgroundMusic();
  }

  @override
  void update(double dt) {
    super.update(dt);

    destroyBulletObjectIfOutOfBounds();
    keepPlayerInBounds();
    explodeIfBulletsHitsBounds();
  }

  void keepPlayerInBounds<T extends PositionComponent>() {
    final margin = 20;
    for (final component in children) {
      if (component is T) {
        if (isOutOfBounds(component: component, margin: margin)) {
          remove(component);
        }
        if (component.position.x > size.x + margin) {
          add(player..position = Vector2(0, component.position.y + margin));
        }

        if (component.position.y > size.y + margin) {
          add(player..position = Vector2(component.position.x + margin, 0));
        }

        if (component.position.y < -margin) {
          add(
            player..position = Vector2(component.position.x, size.y + margin),
          );
        }

        if (component.position.x < -margin) {
          add(
            player..position = Vector2(size.x + margin, component.position.y),
          );
        }
      }
    }
  }

  void explodeIfBulletsHitsBounds() {
    for (final compont in children) {
      if (compont is Bullet) {
        if (isOutOfBounds(component: compont, margin: 0)) {
          Sounds.playExplosionSound();


          camera.viewport.add(
            MoveEffect.by(
              Vector2(30, 30),
              fn.NoiseEffectController(
                duration: 20,
                noise: fn.PerlinNoise(frequency: 400),
              ),
            ),
          );

          camera.viewport.add(
            MoveEffect.by(
              Vector2(30, 30),
              RandomEffectController.uniform(
                CurvedEffectController(200, Curves.linear),
                max: 5,
                min: 1,
                random: Random(500),
              ),
            ),
          );
        }
      }
    }
  }

  void destroyBulletObjectIfOutOfBounds() {
    for (final compont in children) {
      if (compont is Bullet) {
        if (isOutOfBounds(component: compont, margin: 4)) {
          remove(compont);
        }
      }
    }
  }

  bool isOutOfBounds({
    required PositionComponent component,
    required int margin,
  }) {
    return (component.position.x > size.x + margin ||
        component.position.y > size.y + margin ||
        component.position.y < -margin ||
        component.position.x < -margin);
  }

  @override
  void onTapUp(TapUpInfo info) {
    Vector2 velocity = Vector2(0, -1);
    velocity.rotate(player.angle);

    Sounds.playBulletSounds();
    add(Bullet(player.position, velocity));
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
