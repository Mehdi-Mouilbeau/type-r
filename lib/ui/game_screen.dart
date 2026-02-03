import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:rtype/game/audio_manager.dart';
import 'package:rtype/game/level_manager.dart';
import 'package:rtype/ui/credits_overlay.dart';
import 'package:rtype/ui/cutscene_overlay.dart';
import 'package:rtype/ui/lobby_screen.dart';

import '../game/rtype_game.dart';
import 'overlays.dart';

class GameScreen extends StatefulWidget {
  final String playerName;
  const GameScreen({super.key, required this.playerName});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late RTypeGame game;
  int currentLevel = 0;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    game = RTypeGame(
      playerName: widget.playerName,
      currentLevelIndex: currentLevel,
      onReturnToLobby: _returnToLobby,
      onLevelComplete: _onLevelComplete,
    );
  }

  void _onLevelComplete(int nextLevel) {
    if (nextLevel < LevelManager.totalLevels) {
      setState(() {
        currentLevel = nextLevel;
        _initGame();
      });
    } else {
      _returnToLobby();
    }
  }

  void _restartLevel() {
    setState(() {
      _initGame();
    });
  }

  void _returnToLobby() {
    AudioManager.stopMusic();
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LobbyScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        key: ValueKey(currentLevel),
        game: game,
        overlayBuilderMap: {
          'GameOver': (context, game) => GameOverOverlay(
            game: game as RTypeGame,
            onRestart: _restartLevel,
            onReturnToLobby: _returnToLobby,
          ),
          'Victory': (context, game) => VictoryOverlay(
            game: game as RTypeGame,
            onNextLevel: game.hasNextLevel()
                ? () => _onLevelComplete(currentLevel + 1)
                : null,
            onRestart: _restartLevel,
            onReturnToLobby: _returnToLobby,
          ),
          'FinalVictory': (context, game) => VictoryOverlay(
            game: game as RTypeGame,
            onNextLevel: null,
            onRestart: _restartLevel,
            onReturnToLobby: _returnToLobby,
          ),
          'Pause': (context, game) => PauseOverlay(
            game: game as RTypeGame,
            onReturnToLobby: _returnToLobby,
          ),
          'Cutscene': (context, game) {
            final g = game as RTypeGame;

            return CutsceneOverlay(
              title: g.levelConfig.name,
              subtitle:
                  'VAGUES: ${g.levelConfig.totalWaves}\nOBJECTIF: DETRUIRE LE BOSS',
              onFinish: () {
                g.overlays.remove('Cutscene');
                g.resumeEngine();
              },
            );
          },
          'Credits': (context, game) =>
              CreditsOverlay(onReturnToLobby: _returnToLobby),
        },
      ),
    );
  }
}
