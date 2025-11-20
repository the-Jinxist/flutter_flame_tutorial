import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';

class FirstGame extends FlameGame with TapDetector {
  @override
  FutureOr<void> onLoad() async {
    // print("onLoop called");/

    await super.onLoad();
    debugMode = true; 
    // add(FpsComponent());

    final fpsTextComponent = FpsTextComponent(
      position: Vector2(5, 665),
      textRenderer: TextPaint(
        style: TextStyle(
          color: Colors.white, // White color (or choose another visible color)
          fontSize: 50.0, //  Adjust font size if needed
        ),
      ),
    );
    add(fpsTextComponent);


  }

  @override
  void update(double dt) {
    super.update(dt);
    // print("update called");
  }

  @override
  void render(Canvas canvas) {
    canvas.drawPaint(Paint()..color = Colors.red.shade200);
    super.render(canvas);

    // print("render called");
  }

  @override
  void onTapUp(TapUpInfo info) {
    print("onTapUp called");
  }
}
