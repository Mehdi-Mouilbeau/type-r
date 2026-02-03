import 'package:flutter/material.dart';

class CreditsOverlay extends StatelessWidget {
  final VoidCallback onReturnToLobby;

  const CreditsOverlay({
    super.key,
    required this.onReturnToLobby,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.9),
      child: Center(
        child: Container(
          width: 520,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D1A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF00FFFF).withOpacity(0.35),
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'CREDITS',
                style: TextStyle(
                  color: Color(0xFF00FFFF),
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 18),

              const _CreditLine(role: 'GAME', name: 'R-Type Clone'),
              const _CreditLine(role: 'DEV', name: 'Misscrazy'),
              const _CreditLine(role: 'ENGINE', name: 'Flame + Flutter'),
              const _CreditLine(role: 'MUSIC', name: 'stage.mp3 / stage2.mp3 / stage3.mp3'),
              const _CreditLine(role: 'SPECIAL THANKS', name: 'Sona / ChatGPT'),

              const SizedBox(height: 26),
              GestureDetector(
                onTap: onReturnToLobby,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00FFFF).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF00FFFF)),
                  ),
                  child: const Text(
                    'RETOUR AU LOBBY',
                    style: TextStyle(
                      color: Color(0xFF00FFFF),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreditLine extends StatelessWidget {
  final String role;
  final String name;

  const _CreditLine({required this.role, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              role,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.white54,
                fontFamily: 'monospace',
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 260,
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}