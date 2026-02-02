import 'package:flame_audio/flame_audio.dart';

class AudioManager {
  static bool isMusicEnabled = true;
  static bool isSfxEnabled = true;
  static double musicVolume = 0.5;
  static double sfxVolume = 0.7;
  
  // Precharger tous les sons au demarrage
  static Future<void> preload() async {
    await FlameAudio.audioCache.loadAll([
      'stage.mp3',
      // 'music_boss.mp3',
      // 'sfx_shoot.mp3',
      // 'sfx_explosion.mp3',
      // 'sfx_powerup.mp3',
      // 'sfx_hit.mp3',
    ]);
  }
  
  // Musique de fond (en boucle)
  static Future<void> playGameMusic() async {
    if (!isMusicEnabled) return;
    await FlameAudio.bgm.stop();
    await FlameAudio.bgm.play('stage.mp3', volume: musicVolume);
  }
  
  // static Future<void> playBossMusic() async {
  //   if (!isMusicEnabled) return;
  //   await FlameAudio.bgm.stop();
  //   await FlameAudio.bgm.play('music_boss.mp3', volume: musicVolume);
  // }
  
  // static void stopMusic() {
  //   FlameAudio.bgm.stop();
  // }
  
  // Effets sonores
  // static void playShoot() {
  //   if (!isSfxEnabled) return;
  //   FlameAudio.play('sfx_shoot.mp3', volume: sfxVolume * 0.5);
  // }
  
  // static void playExplosion() {
  //   if (!isSfxEnabled) return;
  //   FlameAudio.play('sfx_explosion.mp3', volume: sfxVolume);
  // }
  
  // static void playPowerUp() {
  //   if (!isSfxEnabled) return;
  //   FlameAudio.play('sfx_powerup.mp3', volume: sfxVolume);
  // }
  
  // static void playHit() {
  //   if (!isSfxEnabled) return;
  //   FlameAudio.play('sfx_hit.mp3', volume: sfxVolume);
  // }
  
  // Toggle
  static void toggleMusic() {
    isMusicEnabled = !isMusicEnabled;
    if (!isMusicEnabled) {
      FlameAudio.bgm.stop();
    }
  }
  
  static void toggleSfx() {
    isSfxEnabled = !isSfxEnabled;
  }
}