import 'dart:async';
import 'dart:developer';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter_flame/case_study_4_collidables/my_collidable.dart';

class Circles extends FlameGame with HasCollisionDetection, TapDetector {
  @override
  bool debugMode = true;

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    add(ScreenHitbox());
  }

  @override
  void onTapDown(TapDownInfo info) {
    super.onTapDown(info);

    log('tap!');

    add(MyCollidable(info.eventPosition.widget));
  }
}
