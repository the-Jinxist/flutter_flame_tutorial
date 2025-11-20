import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_flame/case_study_7_particles/excercise/bullet.dart';

class MyCollidable extends PositionComponent
    with HasGameReference, CollisionCallbacks {
  late Vector2 velocity;

  final _collisionColor = const Color.fromRGBO(255, 193, 7, 1);
  final _defaultColor = Colors.cyan;
  Color _currentColor = Colors.cyan;

  bool _isWallHit = false;
  bool _isCollision = false;
  final double _speed = 10;

  int xDirection = 0;
  int yDirection = 0;

  final double radius;

  MyCollidable(Vector2 position, {this.radius = 8})
    : super(position: position, size: Vector2.all(20), anchor: Anchor.center) {
    xDirection = 1;
    yDirection = 1;
    add(CircleHitbox());
  }

  Map<String, MyCollidable> collisions = <String, MyCollidable>{};

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    final center = game.size / 2;

    velocity = (center - position)..scaleTo(_speed);
  }

  @override
  void update(double dt) {
    super.update(dt);

    x += xDirection * _speed * dt;
    y += yDirection * _speed * dt;

    /// get the bounding rectangle for our 'ball' object
    final rect = toRect();

    /// check for collision between the ball and the screen boundaries
    /// by testing each  component of the direction vector's x and y
    List keys = [];
    for (var other in collisions.entries) {
      MyCollidable otherObject = other.value;
      if (distance(otherObject) > size.x) {
        keys.add(other.key);
        // print('removing other: ${otherObject.hashCode}');
      }
    }

    /// remove any keys where the collision has ended.
    collisions.removeWhere((key, value) => keys.contains(key));
    bounceBackOffScreen(rect);

    _updateColor();
    if (_isCollision) {
      _isCollision = false;
    }
    if (_isWallHit) {
      _isWallHit = false;
    }
  }

  void bounceBackOffScreen(Rect rect) {
    /// check if we passed the left or right screen edge
    ///
    if ((rect.left <= 0 && xDirection == -1) ||
        (rect.right >= game.size.x && xDirection == 1)) {
      /// reverse direction
      xDirection = xDirection * -1;
    }

    /// check if we passed the top or bottom screen edge
    ///
    if ((rect.top <= 0 && yDirection == -1) ||
        (rect.bottom >= game.size.y && yDirection == 1)) {
      /// reverse direction
      yDirection = yDirection * -1;
      //print('rect size: $rect screen size: ${gameRef.size}');
    }
  }

  void _updateColor() {
    _currentColor = _isCollision ? _collisionColor : _defaultColor;
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is ScreenHitbox && !_isWallHit) {
      onCollideWithScreen();
      _isWallHit = true;
      return;
    }

    if (collisions.containsKey(other.hashCode.toString())) {
      /// we do, this is an ongoing collision: do nothing
    } else {
      /// this is a new collision so we add it to the mapp of current
      /// collisions
      ///
      ///
      ///
      ///
      if (other is MyCollidable) {
        collisions[other.hashCode.toString()] = other;
      }
      
      onCollideWithOtherCollidables(other);
    }
  }

  void onCollideWithScreen() {}

  void onCollideWithOtherCollidables(PositionComponent other) {
    xDirection = xDirection * -1;
    yDirection = yDirection * -1;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final localCenter = (scaledSize / 2).toOffset();
    canvas.drawCircle(localCenter, radius, Paint()..color = _currentColor);
  }
}
