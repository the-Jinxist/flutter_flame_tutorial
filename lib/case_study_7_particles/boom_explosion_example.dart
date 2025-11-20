import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/particles.dart';
import 'package:flame/sprite.dart';

class BoomExplosionExample extends FlameGame with TapCallbacks {

 @override
  Future<void> onLoad() async {
    await images.load('boom.png');
  }

  @override
  void onTapUp(TapUpEvent event) {
    super.onTapUp(event);

    // get the tap position
    Vector2 position = event.localPosition;
    // adjust the tap position to the prite position byt subtracting the size
    // of the rendered sprite
    // position.sub(Vector2(200, 200));
    // create the ParticleComponent
    ParticleSystemComponent particle = ParticleSystemComponent(
      // use AcceleratedParticle as just a position holder
        position: position,
    size: Vector2(128, 128),
      particle: AcceleratedParticle(
        child: SpriteAnimationParticle(
          animation: getBoomAnimation(),
          size: Vector2(200, 200),
        ),
      ),
    );
    add(particle);

  }

  SpriteAnimation getBoomAnimation() {
    const columns = 8;
    const rows = 8;
    const frames = columns * rows;
    final spriteImage = images.fromCache('boom.png');
    final spritesheet = SpriteSheet.fromColumnsAndRows(
      image: spriteImage,
      columns: columns,
      rows: rows,
    );
    final sprites = List<Sprite>.generate(frames, spritesheet.getSpriteById);
    return SpriteAnimation.spriteList(sprites, stepTime: 0.1);
  }

}