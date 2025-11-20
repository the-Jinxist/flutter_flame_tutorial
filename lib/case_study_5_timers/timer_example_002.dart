import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

class TimerExample002 extends FlameGame with TapCallbacks {
  final TextPaint textPaint = TextPaint(
    style: TextStyle(fontSize: 12.0, fontFamily: 'Awesome Font'),
  );

  int ticks = 0;

  late TimerComponent timerComponent;
  late TimerComponent intervalTimerComponent;

  void onTick() {
    ticks += 1;

    if (intervalTimerComponent.timer.finished) {
      print("timer is finished!");
      return;
    }
  }

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    timerComponent = TimerComponent(period: 10, autoStart: false);
    intervalTimerComponent = TimerComponent(
      period: 1,
      autoStart: false,
      onTick: onTick,
      repeat: true,
    );
 
    add(timerComponent);
    add(intervalTimerComponent);

  }

  @override
  void update(double dt) {
    super.update(dt);

  
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas); 

    textPaint.render(
      canvas,
      "Timer: ${timerComponent.timer.current.toStringAsPrecision(3)}",
      Vector2.all(50),
    );
    textPaint.render(canvas, "Timer: $ticks", Vector2(50, 60));
  }
}
