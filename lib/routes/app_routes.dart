import 'package:flutter/material.dart';
import '../presentation/settings/settings.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/level_complete/level_complete.dart';
import '../presentation/game_board/game_board.dart';
import '../presentation/game_tutorial/game_tutorial.dart';
import '../presentation/level_selection/level_selection.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String settings = '/settings';
  static const String splash = '/splash-screen';
  static const String levelComplete = '/level-complete';
  static const String gameBoard = '/game-board';
  static const String gameTutorial = '/game-tutorial';
  static const String levelSelection = '/level-selection';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    settings: (context) => const Settings(),
    splash: (context) => const SplashScreen(),
    levelComplete: (context) => const LevelComplete(),
    gameBoard: (context) => const GameBoard(),
    gameTutorial: (context) => const GameTutorial(),
    levelSelection: (context) => const LevelSelection(),
    // TODO: Add your other routes here
  };
}
