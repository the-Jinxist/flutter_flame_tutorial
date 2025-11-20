import 'dart:async';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Lifebar extends PositionComponent {
  Lifebar({required this.onLifebarDepleted});

  double strokeWidth = 1.0;
  double lifebarWidth = 110.0;
  double lifebarHeight = 15.0;
  double redZone = 20.0;

  double health = 100;
  final VoidCallback onLifebarDepleted;

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    size.setValues(lifebarWidth, lifebarHeight);

    final backgroundOpacity = Paint()
      ..color = Colors.white.withValues(alpha: 0.35);

    final elements = [
      RectangleComponent()
        ..height = lifebarHeight
        ..width = lifebarWidth
        ..paint = backgroundOpacity,

      Health()
        ..health = health
        ..redZone = redZone
        ..healthHeight = lifebarHeight
        ..healthWidth = lifebarWidth,
    ];

    addAll(elements);
    super.onLoad();
  }

  void takeHit({double? hit}) {
    health -= hit ?? 20;
    final lifebar = children.whereType<Health>();
    if (lifebar.isNotEmpty) {
      final healthBar = lifebar.first;
      healthBar.health = health;

      if (health <= 0) {
        onLifebarDepleted();
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    Paint color = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRect(size.toRect(), color);
  }
}

class Health extends RectangleComponent {
  double healthWidth = 110.0;
  double healthHeight = 15.0;
  double redZone = 20.0;

  double health = 100;

  @override
  FutureOr<void> onLoad() async {
    size.setValues(healthWidth, healthHeight);

    super.onLoad();
  }

  @override
  void update(double dt) {
    super.update(dt);

    final newWidth = (health / 100) * healthWidth;

    if (health < 40) {
      size.setValues(newWidth, healthHeight);
      return;
    }

    if (health < 60) {
      size.setValues(newWidth, healthHeight);
      return;
    }

    if (health < 80) {
      size.setValues(newWidth, healthHeight);
      return;
    }
  }

  @override
  void render(Canvas canvas) {
    final color = Paint()
      ..style = PaintingStyle.fill
      ..color = _getHealthValues();

    canvas.drawRect(size.toRect(), color);
  }

  Color _getHealthValues() {
    if (health < redZone) {
      return (Colors.red);
    }

    if (health < 60) {
      return (Colors.yellow);
    }

    return (Colors.green);
  }
}
