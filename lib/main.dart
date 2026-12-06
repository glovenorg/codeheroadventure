import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/level_provider.dart';
import 'screens/game_screen.dart';

void main() {
  runApp(const CodeHeroApp());
}

class CodeHeroApp extends StatelessWidget {
  const CodeHeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LevelProvider()),
      ],
      child: MaterialApp(
        title: 'Code Hero Adventure',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const GameScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
