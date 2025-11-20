import 'package:flame_audio/flame_audio.dart';

class Sounds {
  static late AudioPool _lazerPool;
  static late AudioPool _explosionPool;
  static late AudioPool _swooshPool;


  static Future<void> initializeSounds() async {
    await FlameAudio.bgm.initialize();
    _lazerPool = await FlameAudio.createPool(
      'laser_004.wav',
      minPlayers: 3,
      maxPlayers: 4,
    );

    _explosionPool = await FlameAudio.createPool(
      'explosion.wav',
      minPlayers: 3,
      maxPlayers: 4,
    );

     _swooshPool = await FlameAudio.createPool(
      'swoosh.wav',
      minPlayers: 3,
      maxPlayers: 4,
    );
  }

  static Future<void> playBulletSounds() async {
    _lazerPool.start();
  }

  static Future<void> playExplosionSound() async {
    _explosionPool.start();
  }

  static Future<void> playSwooshSound() async {
    _swooshPool.start();
  }

  static void startBackgroundMusic() {
    FlameAudio.bgm.play('race_to_mars.mp3', volume: 0.5);
  }
}
