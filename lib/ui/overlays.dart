import 'package:flutter/material.dart';
import 'package:rtype/game/level_manager.dart';

import '../game/rtype_game.dart';

/// =======================================================
/// GAME OVER
/// =======================================================
class GameOverOverlay extends StatelessWidget {
  final RTypeGame game;
  final VoidCallback onRestart;
  final VoidCallback onReturnToLobby;

  const GameOverOverlay({
    super.key,
    required this.game,
    required this.onRestart,
    required this.onReturnToLobby,
  });

  @override
  Widget build(BuildContext context) {
    return _BaseOverlay(
      title: 'GAME OVER',
      titleColor: Colors.redAccent,
      score: game.score,
      playerName: game.playerName,
      primaryButtonLabel: 'REJOUER',
      onPrimaryPressed: onRestart,
      onReturnToLobby: onReturnToLobby,
    );
  }
}

/// =======================================================
/// VICTORY
/// =======================================================
class VictoryOverlay extends StatelessWidget {
  final RTypeGame game;
  final VoidCallback? onNextLevel;
  final VoidCallback onRestart;
  final VoidCallback onReturnToLobby;

  const VictoryOverlay({
    super.key,
    required this.game,
    this.onNextLevel,
    required this.onRestart,
    required this.onReturnToLobby,
  });

  @override
  Widget build(BuildContext context) {
    return _BaseOverlay(
      title: 'MISSION ACCOMPLIE',
      titleColor: const Color(0xFF00FF88),
      score: game.score,
      playerName: game.playerName,
      primaryButtonLabel: onNextLevel != null ? 'NIVEAU SUIVANT' : 'REJOUER',
      onPrimaryPressed: onNextLevel ?? onRestart,
      onReturnToLobby: onReturnToLobby,
    );
  }
}

/// =======================================================
/// PAUSE
/// =======================================================
class PauseOverlay extends StatefulWidget {
  final RTypeGame game;
  final VoidCallback onReturnToLobby;

  const PauseOverlay({
    super.key,
    required this.game,
    required this.onReturnToLobby,
  });

  @override
  State<PauseOverlay> createState() => _PauseOverlayState();
}

class _PauseOverlayState extends State<PauseOverlay> {
  late int _selectedLevelIndex;

  @override
  void initState() {
    super.initState();
    _selectedLevelIndex = widget.game.currentLevelIndex;
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;

    final levels = List.generate(
      LevelManager.totalLevels,
      (i) => LevelManager.getLevel(i),
    );

    return _BaseOverlay(
      title: 'PAUSE',
      titleColor: const Color(0xFF00FFFF),
      score: game.score,
      playerName: game.playerName,
      primaryButtonLabel: 'REPRENDRE',
      onPrimaryPressed: () {
        game.overlays.remove('Pause');
        game.resumeEngine();
      },
      onReturnToLobby: widget.onReturnToLobby,
      showScore: false,

      // ✅ Dropdown de choix de niveau
      extraWidget: Column(
        children: [
          const SizedBox(height: 16),
          const Text(
            'Choisir un niveau (test)',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),

          DropdownButton<int>(
            value: _selectedLevelIndex, // ✅ on utilise le state
            dropdownColor: const Color(0xFF1A1A2E),
            items: List.generate(LevelManager.totalLevels, (i) {
              final cfg = levels[i];
              return DropdownMenuItem<int>(
                value: i, // ✅ ici c’est l’index, pas cfg.index
                child: Text(
                  '${i + 1}. ${cfg.name}',
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }),
            onChanged: (i) async {
              if (i == null) return;
              setState(() => _selectedLevelIndex = i);

              // ✅ change de niveau
              await game.loadLevel(i);

              // ✅ ferme la pause (optionnel)
              game.overlays.remove('Pause');
              game.resumeEngine();
            },
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// BASE OVERLAY (commun)
/// =======================================================
class _BaseOverlay extends StatelessWidget {
  final String title;
  final Color titleColor;
  final int score;
  final String playerName;
  final String primaryButtonLabel;
  final VoidCallback onPrimaryPressed;
  final VoidCallback onReturnToLobby;
  final bool showScore;
  final Widget? extraWidget;

  const _BaseOverlay({
    required this.title,
    required this.titleColor,
    required this.score,
    required this.playerName,
    required this.primaryButtonLabel,
    required this.onPrimaryPressed,
    required this.onReturnToLobby,
    this.showScore = true,
    this.extraWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: titleColor.withOpacity(0.5), width: 2),
            boxShadow: [
              BoxShadow(color: titleColor.withOpacity(0.3), blurRadius: 30),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: titleColor, blurRadius: 20)],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Pilote: $playerName',
                style: const TextStyle(color: Color(0xFF00FFFF), fontSize: 18),
              ),
              if (showScore) ...[
                const SizedBox(height: 8),
                Text(
                  'Score: $score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
              if (extraWidget != null) extraWidget!,
              const SizedBox(height: 32),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OverlayButton(
                    label: primaryButtonLabel,
                    color: titleColor,
                    onTap: onPrimaryPressed,
                  ),
                  const SizedBox(width: 16),
                  _OverlayButton(
                    label: 'LOBBY',
                    color: Colors.grey,
                    onTap: onReturnToLobby,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =======================================================
/// BUTTON
/// =======================================================
class _OverlayButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _OverlayButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}