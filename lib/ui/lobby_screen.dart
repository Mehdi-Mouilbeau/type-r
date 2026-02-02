import 'package:flutter/material.dart';

import '../app/rtype_app.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _nameController = TextEditingController();
  late final AnimationController _animController;
  late final Animation<double> _pulseAnimation;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _startGame() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      setState(() => _errorMessage = 'Veuillez entrer votre nom de pilote');
      return;
    }
    if (name.length < 2) {
      setState(() => _errorMessage = 'Le nom doit contenir au moins 2 caracteres');
      return;
    }

    setState(() => _errorMessage = null);

    Navigator.of(context).pushReplacementNamed(
      RTypeApp.gameRoute,
      arguments: name,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0D0D1A),
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _pulseAnimation,
                  child: const Text(
                    'R-TYPE',
                    style: TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00FFFF),
                      shadows: [
                        Shadow(color: Color(0xFF00FFFF), blurRadius: 20),
                        Shadow(color: Color(0xFF0080FF), blurRadius: 40),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'CLONE',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF888888),
                    letterSpacing: 20,
                  ),
                ),
                const SizedBox(height: 60),

                Container(
                  width: 300,
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        const Color(0xFF00FFFF).withOpacity(0.5),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                const Text(
                  'IDENTIFICATION DU PILOTE',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF00FFFF),
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 16),

                SizedBox(
                  width: 300,
                  child: TextField(
                    controller: _nameController,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Entrez votre nom',
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.3),
                        fontSize: 18,
                      ),
                      filled: true,
                      fillColor: const Color(0xFF1A1A2E),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: Color(0xFF00FFFF),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: const Color(0xFF00FFFF).withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: Color(0xFF00FFFF),
                          width: 2,
                        ),
                      ),
                    ),
                    onSubmitted: (_) => _startGame(),
                  ),
                ),

                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorMessage!,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 14,
                    ),
                  ),
                ],

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: _startGame,
                  child: AnimatedBuilder(
                    animation: _animController,
                    builder: (context, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF00FFFF), Color(0xFF0080FF)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00FFFF).withOpacity(
                                0.3 + 0.2 * _pulseAnimation.value,
                              ),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Text(
                          'LANCER LA MISSION',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D0D1A),
                            letterSpacing: 2,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 60),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFF00FFFF).withOpacity(0.2),
                    ),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        'CONTROLES',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF00FFFF),
                          letterSpacing: 4,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Deplacez votre doigt pour controler le vaisseau\nLe tir est automatique',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF888888),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}