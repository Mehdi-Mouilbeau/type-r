import 'package:flame_audio/flame_audio.dart';

class AudioManager {
  static bool isMusicEnabled = true;
  static bool isSfxEnabled = true;

  static double musicVolume = 0.5;
  static double sfxVolume = 0.7;

  static String? _currentMusic;

  // =====================================================
  // PRELOAD
  // =====================================================
  static Future<void> preload() async {
    await FlameAudio.audioCache.loadAll([
      'stage.mp3',
      'stage2.mp3',
      'stage3.mp3',
      'stage4.mp3',
      'stage5.mp3',
      'stage6.mp3',
      'stage7.mp3',
      'stage8.mp3',
      'stage9.mp3',
      'stage10.mp3',
      'stage11.mp3',
      'stage12.mp3',
      'stage13.mp3',
      'stage14.mp3',
      'stage15.mp3',
      'stage16.mp3',
      'stage17.mp3',
      'stage18.mp3',
    ]);
  }

  // =====================================================
  // MUSIQUE PAR STAGE
  // =====================================================
  static Future<void> playStageMusic(int levelIndex) async {
    if (!isMusicEnabled) return;

    final musicFile = _musicForLevel(levelIndex);

    // ✅ évite de relancer la même musique
    if (_currentMusic == musicFile) return;

    _currentMusic = musicFile;

    await FlameAudio.bgm.stop();
    await FlameAudio.bgm.play(musicFile, volume: musicVolume);
  }

  static String _musicForLevel(int levelIndex) {
    switch (levelIndex) {
      case 0:
        return 'stage.mp3';
      case 1:
        return 'stage2.mp3';
      case 2:
        return 'stage3.mp3';
      case 3:
        return 'stage4.mp3';
      case 4:
        return 'stage5.mp3';
      case 5:
        return 'stage6.mp3';
      case 6:
        return 'stage7.mp3';
      case 7:
        return 'stage8.mp3';
      case 8:
        return 'stage9.mp3';
      case 9:
        return 'stage10.mp3';
      case 10:
        return 'stage11.mp3';
      case 11:
        return 'stage12.mp3';
      case 12:
        return 'stage13.mp3';
      case 13:
        return 'stage14.mp3';
      case 14:
        return 'stage15.mp3';
      case 15:
        return 'stage16.mp3';
      case 16:
        return 'stage17.mp3';
      case 17:
        return 'stage18.mp3';
      default:
        return 'stage.mp3';
    }
  }

  // =====================================================
  // STOP / TOGGLE
  // =====================================================
  static void stopMusic() {
    _currentMusic = null;
    FlameAudio.bgm.stop();
  }

  static void toggleMusic() {
    isMusicEnabled = !isMusicEnabled;
    if (!isMusicEnabled) {
      stopMusic();
    }
  }

  static void toggleSfx() {
    isSfxEnabled = !isSfxEnabled;
  }
}






// je mets ça de coté :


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
  