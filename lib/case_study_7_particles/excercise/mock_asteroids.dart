import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/particles.dart';
import 'package:flutter_flame/case_study_1_essentials/lifebar.dart';
import 'package:flutter_flame/case_study_4_collidables/my_collidable.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/bullet.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/case_study_7_exercise.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/player.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/utils.dart'
    show Utils;

class MockAsteroids extends MyCollidable {
  final Vector2 initialVelocity;

  MockAsteroids(super.position, this.initialVelocity, {super.radius})
    : super() {
    xDirection = initialVelocity.x.toInt();
    yDirection = initialVelocity.y.toInt();
  }

  Map<String, Bullet> bulletCollisions = <String, Bullet>{};

  @override
  Future<void> onLoad() async {
    velocity = initialVelocity;
    add(
      Lifebar(onLifebarDepleted: () async {})
        ..health = 10
        ..lifebarHeight = 7
        ..redZone = 10
        ..lifebarWidth = 80
        ..position = Vector2(10, -10),
    );
  }

  @override
  void bounceBackOffScreen(Rect rect) {}

  @override
  void onCollideWithOtherCollidables(PositionComponent other) {
    if (other is Bullet || other is Player) {
      doDeath(isBullet: other is Bullet);
    }
  }

  Future<void> doDeath({bool isBullet = false}) async {
    final animation = await Utils.getBoomAnimation();
    final ParticleSystemComponent particle = ParticleSystemComponent(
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

    if (game is CaseStudy7Exercise && isBullet) {
      (game as CaseStudy7Exercise).score++;
    }
     
    add(particle);

    Future.delayed(Duration(milliseconds: 300), () {
      removeFromParent();
    });
  }

  @override
  void onCollideWithScreen() {}

  void takeHit() {
    final lifebar = children.whereType<Lifebar>();
    if (lifebar.isNotEmpty) {
      lifebar.first.takeHit(hit: 10);
    }
  }
}
