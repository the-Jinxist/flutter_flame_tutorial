import 'dart:async';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/timer.dart';
import 'package:flutter/material.dart';

class TimerExample001 extends FlameGame with TapCallbacks {
  final TextPaint textPaint = TextPaint(
    style: TextStyle(fontSize: 12.0, fontFamily: 'Awesome Font'),
  );

  int ticks = 0;
  
  final Timer timer = Timer(10, autoStart: false);
  late Timer intervalTimer = Timer(
    1,
    autoStart: false,
    onTick: onTick,
    repeat: true,
  );

  void onTick() {
    ticks += 1;

    if (timer.finished) {
      print("timer is finished!");
      return;
    }
  }

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    timer.start();
    intervalTimer.start();
  }

  @override
  void update(double dt) {
    super.update(dt);

    timer.update(dt);
    intervalTimer.update(dt);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    textPaint.render(
      canvas,
      "Timer: ${timer.current.toStringAsPrecision(3)}",
      Vector2.all(50),
    );
    textPaint.render(canvas, "Timer: $ticks", Vector2(50, 60));
  }
}
