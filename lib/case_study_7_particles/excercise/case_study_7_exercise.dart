import 'dart:async';
import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart'
    show
        CircleComponent,
        JoystickComponent,
        ParallaxComponent,
        ParticleSystemComponent,
        PositionComponent,
        Timer,
        TimerComponent;
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart'
    show Colors, EdgeInsets, ImageRepeat, Paint, TextStyle;
import 'package:flutter_flame/case_study_3_sounds/sounds.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/bullet.dart'
    show Bullet;
import 'package:flutter_flame/case_study_7_particles/excercise/mock_asteroids.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/player.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/unique_collisions_mixin.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/utils.dart';

class CaseStudy7Exercise extends FlameGame
    with HasCollisionDetection, TapCallbacks, UniqueCollisionsMixin {
  late Timer intervalTimer = Timer(
    3,
    autoStart: false,
    onTick: onTick,
    repeat: true,
    tickCount: 100,
  );

  late Player player;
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

  static const int numPlayerLivesExtra = 3;
  late TimerComponent spawnTimer;

  int playerLivesLeft = numPlayerLivesExtra;

  int numberOfBulletsShot = 0;

  int score = 0;

  final textDashboard = TextPaint(
    style: const TextStyle(color: Colors.white, fontSize: 15),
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

    player = Player(
      joystick,
      onDie: (position) {
        playDeathAnimation(position);
      },
    );

    final parallax = await loadParallax(
      _parallaxImages,
      baseVelocity: Vector2(0.0, 5),
      velocityMultiplierDelta: Vector2(1.0, 1.8),
      repeat: ImageRepeat.repeat,
    );

    final component = ParallaxComponent(parallax: parallax);
    spawnTimer = TimerComponent(
      period: 4.00,
      autoStart: true,
      removeOnFinish: true,
      onTick: () {
        if (!isPlayerAlive()) {
          playerLivesLeft--;
          if (playerLivesLeft >= 0) {
            player = Player(
              joystick,
              onDie: (position) {
                playDeathAnimation(position);
              },
            );
            add(player);
          }
        }
      },
      repeat: true,
    );

    add(component);
    add(player);
    add(joystick);
    add(spawnTimer);

    intervalTimer.start();
    add(ScreenHitbox());

    Sounds.startBackgroundMusic();
  }

  void playDeathAnimation(Vector2 position) async {
    final animation = await Utils.getBoomAnimation();
    ParticleSystemComponent particle = ParticleSystemComponent(
      // use AcceleratedParticle as just a position holder
      position: position,
      size: Vector2(128, 128),
      particle: AcceleratedParticle(
        child: SpriteAnimationParticle(
          animation: animation,
          size: Vector2(200, 200),
        ),
      ),
    );
    add(particle);

    if (playerLivesLeft == 0) {
      Future.delayed(Duration(seconds: 1), () {
        pauseEngine();
      });
    }
  }

  void keepPlayerInBounds() {
    final margin = 20;
    for (final component in children) {
      if (component is MockAsteroids) {
        if (isOutOfBounds(component: component, margin: margin)) {
          remove(component);
        }
        if (component.position.x > size.x + margin) {
          add(component..position = Vector2(0, component.position.y + margin));
        }

        if (component.position.y > size.y + margin) {
          add(component..position = Vector2(component.position.x + margin, 0));
        }

        if (component.position.y < -margin) {
          add(
            component
              ..position = Vector2(component.position.x, size.y + margin),
          );
        }

        if (component.position.x < -margin) {
          add(
            component
              ..position = Vector2(size.x + margin, component.position.y),
          );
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
  void onTapUp(TapUpEvent event) {
    if (isPlayerAlive()) {
      Vector2 velocity = Vector2(0, -1);
      velocity.rotate(player.angle);

      Sounds.playBulletSounds();
      add(Bullet(player.position, velocity));
      numberOfBulletsShot++;
    }
  }

  void onTick() {
    final asteroids = children.whereType<MockAsteroids>();
    if (asteroids.length > 10) {
      return;
    }

    add(
      MockAsteroids(
        Utils.generateRandomPosition(size, Vector2(30, 40)),
        Utils.generateRandomVelocity(size, 10, 20),
        radius: 30,
      ),
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    if (playerLivesLeft >= 0) {
      textDashboard.render(
        canvas,
        'extra lives: $playerLivesLeft',
        Vector2(20, 20),
      );
    } else {
      textDashboard.render(
        canvas,
        'Game Over',
        Vector2(size.x / 2, size.y / 2),
      );
    }

    textDashboard.render(
      canvas,
      'shots: ${numberOfBulletsShot.toString()}',
      Vector2(20, 30),
    );

    textDashboard.render(
      canvas,
      'Score: ${score.toString()}',
      Vector2(size.x - 100, 20),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    intervalTimer.update(dt);
    keepPlayerInBounds();
  }

  bool isPlayerAlive() {
    bool result = false;

    if (children.any((element) => element is Player)) {
      result = true;
    }

    return result;
  }
}
