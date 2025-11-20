import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/cupertino.dart';

class ParallaxFlameGameOne extends FlameGame {
  final _parallaxImages = [
    ParallaxImageData('small_stars.png'),
    ParallaxImageData('big_stars.png'),
  ];

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    final parallax = await loadParallax(
      _parallaxImages,
      baseVelocity: Vector2(0.0, 5),
      velocityMultiplierDelta: Vector2(1.0, 1.8),
      repeat: ImageRepeat.repeat
    );

    final component = ParallaxComponent(parallax: parallax);
    add(component);
  }
}
