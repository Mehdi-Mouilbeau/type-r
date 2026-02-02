import 'package:flutter/material.dart';

import '../ui/game_screen.dart';
import '../ui/lobby_screen.dart';

class RTypeApp extends StatelessWidget {
  const RTypeApp({super.key});

  static const lobbyRoute = '/';
  static const gameRoute = '/game';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'R-Type Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D1A),
      ),
      initialRoute: lobbyRoute,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case lobbyRoute:
            return MaterialPageRoute(builder: (_) => const LobbyScreen());

          case gameRoute:
            final playerName = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => GameScreen(playerName: playerName),
            );

          default:
            return MaterialPageRoute(builder: (_) => const LobbyScreen());
        }
      },
    );
  }
}