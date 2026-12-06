import 'package:flutter/material.dart';

class LevelProvider with ChangeNotifier {
  int _currentLevel = 1;
  String _status = "Waiting for command...";

  int get currentLevel => _currentLevel;
  String get status => _status;

  void runCode(List<String> commands) {
    if (commands.contains("move_forward()")) {
      _status = "Hero moved forward! Level $_currentLevel passed.";
      _currentLevel++;
    } else {
      _status = "Nothing happened. Try a command.";
    }
    notifyListeners();
  }
}
