import 'dart:developer';

import 'package:flame/components.dart';
import 'package:flutter_flame/case_study_1_essentials/lifebar.dart';
import 'package:flutter_flame/case_study_3_sounds/sounds.dart';
import 'package:flutter_flame/case_study_4_collidables/my_collidable.dart';
import 'package:flutter_flame/case_study_5_timers/case_5_exercise.dart';

class CollidableWithLifebar extends MyCollidable {
  CollidableWithLifebar(super.position, {super.radius}) : super();

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      Lifebar(
          onLifebarDepleted: () {
            removeFromParent();
          },
        )
        ..health = 100
        ..lifebarHeight = 7
        ..redZone = 30
        ..lifebarWidth = 100 - 10
        ..position = Vector2(10, -10),
    );
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    String collisionID;
    if (other.hashCode > hashCode) {
      collisionID = "$hashCode${other.hashCode}";
    } else {
      collisionID = "${other.hashCode}$hashCode";
    }

    if (game is Case5Exercise) {
      (game as Case5Exercise).observedCollision.add(collisionID);
    }
  }

  @override
  void onCollideWithOtherCollidables(PositionComponent other) {
    super.onCollideWithOtherCollidables(other);

    Sounds.playSwooshSound();

    log("collide with other collidables");

    takeHit();
  }

  @override
  void onCollideWithScreen() {
    super.onCollideWithScreen();

    log("collide with screen");

    takeHit();
  }

  void takeHit() {
    final lifebar = children.whereType<Lifebar>();
    if (lifebar.isNotEmpty) {
      lifebar.first.takeHit(hit: 10);
    }
  }
}
