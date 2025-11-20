import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';

class ParallaxFlameGame extends FlameGame {
  final _parallaxImages = {
    1.0: ParallaxImageData('bg.png'),
    1.5: ParallaxImageData('mountain-far.png'),
    2.3: ParallaxImageData('mountains.png'),
    3.8: ParallaxImageData('trees.png'),
    24.0: ParallaxImageData('foreground-trees.png'),
  };
  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    Flame.device.fullScreen();
    Flame.device.setLandscape();

    final layers = <ParallaxLayer>[];
    for (final entry in _parallaxImages.entries) {
      final layer = await loadParallaxLayer(
        entry.value,
        velocityMultiplier: Vector2(entry.key, 1.0),
      );
      layers.add(layer);
    }

    final parallax = ParallaxComponent(
      parallax: Parallax(layers, baseVelocity: Vector2(20, 0)),
    );
    add(parallax);
  }
}
