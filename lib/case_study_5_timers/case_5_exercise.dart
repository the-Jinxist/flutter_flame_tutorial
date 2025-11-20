import 'dart:async';
import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/timer.dart';
import 'package:flame/game.dart';
import 'package:flutter_flame/case_study_3_sounds/sounds.dart';
import 'package:flutter_flame/case_study_5_timers/collidable_with_lifebar.dart';

class Case5Exercise extends FlameGame with HasCollisionDetection {

  Set<String> observedCollision = {};

  late Timer intervalTimer = Timer(
    1,
    autoStart: false,
    onTick: onTick,
    repeat: true,
    tickCount: 100,
  );

  void onTick() {
    final randomPositionX =
        30 + Random().nextDouble() * size.toRect().width - 30;
    final randomPositionY =
        30 + Random().nextDouble() * size.toRect().height - 30;

    add(CollidableWithLifebar(Vector2(randomPositionX, randomPositionY)));
  }

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    await Sounds.initializeSounds();
    intervalTimer.start();
    add(ScreenHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    intervalTimer.update(dt);
  }
}
