import 'package:flutter/material.dart';
import '../features/game/game_screen.dart';

class MiniDuelArenaApp extends StatelessWidget {
  const MiniDuelArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Duel Arena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF0B429),
          surface: Color(0xFF0A0A12),
        ),
        scaffoldBackgroundColor: const Color(0xFF0A0A12),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}
