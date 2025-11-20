import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/mock_asteroids.dart';

class Player extends SpriteComponent with HasGameReference, CollisionCallbacks {
  double maxSpeed = 300.0;
  final JoystickComponent joystick;
  final Function(Vector2 position) onDie;

  Player(this.joystick, {required this.onDie}) : super(size: Vector2.all(50.0)) {
    anchor = Anchor.center;
    add(RectangleHitbox());
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is MockAsteroids) {
      onDie(position);
      removeFromParent();
    }
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    //
    // ship png comes from Kenny
    // https://www.kenney.nl/assets
    //
    await game.images.load('boom.png');
    sprite = await game.loadSprite('asteroids_ship.png');
    position = game.size / 2;
  }

  @override
  void update(double dt) {
    //
    // if the joystick has moved
    if (!joystick.delta.isZero()) {
      position.add(joystick.relativeDelta * maxSpeed * dt);
      angle = joystick.delta.screenAngle();
    }
  }
}
