import 'package:flame/components.dart';
import 'package:flame/game.dart';

mixin UniqueCollisionsMixin on FlameGame {
  Set<String> observedCollision = {};

  void addCollision(String key, PositionComponent value) {
    observedCollision.add(key);
  }
}
