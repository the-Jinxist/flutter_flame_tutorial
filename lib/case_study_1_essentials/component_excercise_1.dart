import 'dart:async';
import 'dart:math';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flame/palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_flame/case_study_1_essentials/lifebar.dart';

class ComponentExercise1 extends FlameGame with DoubleTapDetector, TapDetector {
  bool isRunning = true;
  final squareSize = 45.0;

  final TextPaint textPaint = TextPaint(
    style: TextStyle(fontSize: 12.0, fontFamily: 'Awesome Font'),
  );

  @override
  bool get debugMode => false;

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    print("size: ${size.x}, ${size.y}");
  }

  @override
  void onTapUp(TapUpInfo info) {
    final randomVelocity = Vector2.random();
    final randomSpeed = 10 + Random().nextDouble() * 50;

    final randomPositionX =
        30 + Random().nextDouble() * size.toRect().width - 30;
    final randomPositionY =
        30 + Random().nextDouble() * size.toRect().height - 30;

    //The touch point where the event happened
    final touchPoint = info.eventPosition.widget;

    //[children] is a list of the components
    final handled = children.any((element) {
      if (element.containsPoint(touchPoint) && element is Square) {
        // element.velocity.negate();

        if (element.health == 0) {
          remove(element);
        } else {
          element.takeHit();
        }
        // element.angle = -element.angle;
        return true;
      }
      return false;
    });

    if (!handled) {
      add(
        Square()
          ..velocity = randomVelocity * randomSpeed
          ..height = squareSize
          ..width = squareSize
          ..position = Vector2(randomPositionX, randomPositionY),
      );
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    for (final compont in children) {
      if (compont is RectangleComponent) {
        if (compont.position.x > size.x + squareSize ||
            compont.position.y > size.y + squareSize ||
            compont.position.y < -squareSize ||
            compont.position.x < -squareSize) {
          remove(compont);
        }
      }
    }
  }

  @override
  void render(Canvas canvas) {
    textPaint.render(
      canvas,
      "objects active: ${children.length}",
      Vector2(50, 50),
    );
    super.render(canvas);
  }

  @override
  void onDoubleTap() {
    super.onDoubleTap();

    if (isRunning) {
      pauseEngine();
    } else {
      resumeEngine();
    }

    isRunning = !isRunning;
  }
}

class Square extends RectangleComponent {
  Vector2 velocity = Vector2.zero();

  double rotationSpeed = 0.3;
  Paint color = BasicPalette.white.paint()..color = Colors.blue;

  double health = 100;

  void takeHit() {
    health -= 20;
    final lifebar = children.whereType<Lifebar>();
    if (lifebar.isNotEmpty) {
      lifebar.first.takeHit();
    }
  }

  @override
  FutureOr<void> onLoad() {
    super.onLoad();
    anchor = Anchor.center;

    add(
      Lifebar(onLifebarDepleted: () {})
        ..health = health
        ..lifebarHeight = 7
        ..redZone = 30
        ..lifebarWidth = size.toRect().width - 10
        ..position = Vector2(10, -10),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    position += velocity * dt;

    final angleDelta = dt * rotationSpeed;
    angle -= angleDelta % (2 * pi);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    canvas.drawRect(size.toRect(), color);
  }
}

class Asteroid extends PolygonComponent with HasGameReference {
  Asteroid(super.vertices);

  

}
