import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/level_provider.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LevelProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Code Hero Lvl ${provider.currentLevel}')),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Icon(Icons.videogame_asset, size: 100, color: Colors.blue),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Column(
              children: [
                Text(provider.status, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () => provider.runCode(["move_forward()"]),
                      child: const Text('move_forward()'),
                    ),
                    ElevatedButton(
                      onPressed: () => provider.runCode(["turn_left()"]),
                      child: const Text('turn_left()'),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
