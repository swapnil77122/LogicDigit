import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/add_row_button_widget.dart';
import './widgets/game_grid_widget.dart';
import './widgets/game_header_widget.dart';
import './widgets/pause_modal_widget.dart';

class GameBoard extends StatefulWidget {
  const GameBoard({super.key});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  // Game state variables
  int currentLevel = 1;
  int remainingSeconds = 120; // 2 minutes
  bool isPaused = false;
  bool isGameComplete = false;
  Timer? gameTimer;

  // Grid data
  List<List<int?>> gridData = [];
  List<List<bool>> selectedCells = [];
  List<List<bool>> matchedCells = [];

  // Selection state
  int? selectedRow;
  int? selectedCol;

  // Game statistics
  int moveCount = 0;
  int matchCount = 0;

  // Mock game data for different levels
  final Map<int, List<List<int?>>> levelData = {
    1: [
      [5, 8, 7, 4, 9, 4],
      [7, 5, 1, 2, 4, 4],
      [6, 4, 6, 7, 1, 1],
      [null, null, null, null, null, null],
    ],
    2: [
      [3, 7, 4, 6, 1, null],
      [9, 1, 5, 5, 2, null],
      [8, 2, 3, 7, 4, null],
      [6, 4, 9, 1, 8, null],
      [null, null, null, null, null, null],
    ],
    3: [
      [1, 9, 2, 8, 3, 7],
      [4, 6, 5, 5, 1, 9],
      [2, 8, 3, 7, 4, 6],
      [5, 5, 1, 9, 2, 8],
      [3, 7, 4, 6, 1, 9],
      [null, null, null, null, null, null],
    ],
  };

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  void _initializeGame() {
    final level = levelData[currentLevel] ?? levelData[1]!;
    gridData = level.map((row) => List<int?>.from(row)).toList();

    selectedCells = List.generate(
      gridData.length,
      (index) => List.generate(gridData[index].length, (index) => false),
    );

    matchedCells = List.generate(
      gridData.length,
      (index) => List.generate(gridData[index].length, (index) => false),
    );

    selectedRow = null;
    selectedCol = null;
    moveCount = 0;
    matchCount = 0;
    remainingSeconds = 120;
    isGameComplete = false;
  }

  void _startTimer() {
    gameTimer?.cancel();
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!isPaused && !isGameComplete) {
        setState(() {
          remainingSeconds--;
          if (remainingSeconds <= 0) {
            _handleGameOver();
          }
        });
      }
    });
  }

  void _handleGameOver() {
    gameTimer?.cancel();
    setState(() {
      isGameComplete = true;
    });

    // Show game over dialog
    _showGameOverDialog();
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Time\'s Up!',
          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
            color: AppTheme.alertRed,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You made $matchCount matches in $moveCount moves.',
              style: AppTheme.lightTheme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              'Keep practicing to improve your skills!',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.mutedPurple,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _restartLevel();
            },
            child: Text(
              'Try Again',
              style: TextStyle(color: AppTheme.primaryBlue),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushReplacementNamed(context, '/level-selection');
            },
            child: const Text('Level Select'),
          ),
        ],
      ),
    );
  }

  void _onCellTap(int row, int col) {
    if (isPaused || isGameComplete || gridData[row][col] == null) return;

    setState(() {
      moveCount++;

      if (selectedRow == null || selectedCol == null) {
        // First selection
        _clearSelections();
        selectedRow = row;
        selectedCol = col;
        selectedCells[row][col] = true;
      } else if (selectedRow == row && selectedCol == col) {
        // Deselect current cell
        _clearSelections();
      } else {
        // Second selection - attempt match
        final firstValue = gridData[selectedRow!][selectedCol!]!;
        final secondValue = gridData[row][col]!;

        if (_isValidMatch(firstValue, secondValue)) {
          // Valid match
          _handleValidMatch(selectedRow!, selectedCol!, row, col);
          HapticFeedback.lightImpact();
        } else {
          // Invalid match
          _handleInvalidMatch(row, col);
          HapticFeedback.heavyImpact();
        }

        _clearSelections();
      }
    });
  }

  bool _isValidMatch(int value1, int value2) {
    return value1 == value2 || (value1 + value2 == 10);
  }

  void _handleValidMatch(int row1, int col1, int row2, int col2) {
    matchedCells[row1][col1] = true;
    matchedCells[row2][col2] = true;
    matchCount++;

    // Check if level is complete
    if (_checkLevelComplete()) {
      _handleLevelComplete();
    }
  }

  void _handleInvalidMatch(int row, int col) {
    // Trigger shake animation on both cells
    final selectedCellKey = GlobalKey();
    final currentCellKey = GlobalKey();

    // Find and trigger animation on grid cells
    // This would require accessing the GridCellWidget state
    // For now, we'll just provide visual feedback through color change
  }

  bool _checkLevelComplete() {
    for (int i = 0; i < gridData.length; i++) {
      for (int j = 0; j < gridData[i].length; j++) {
        if (gridData[i][j] != null && !matchedCells[i][j]) {
          // Check if this cell has any valid matches
          if (_hasValidMoves(i, j)) {
            return false;
          }
        }
      }
    }
    return true;
  }

  bool _hasValidMoves(int row, int col) {
    final value = gridData[row][col];
    if (value == null || matchedCells[row][col]) return false;

    for (int i = 0; i < gridData.length; i++) {
      for (int j = 0; j < gridData[i].length; j++) {
        if (i == row && j == col) continue;
        final otherValue = gridData[i][j];
        if (otherValue != null && !matchedCells[i][j]) {
          if (_isValidMatch(value, otherValue)) {
            return true;
          }
        }
      }
    }
    return false;
  }

  void _handleLevelComplete() {
    gameTimer?.cancel();
    setState(() {
      isGameComplete = true;
    });

    // Navigate to level complete screen
    Navigator.pushReplacementNamed(context, '/level-complete');
  }

  void _clearSelections() {
    selectedRow = null;
    selectedCol = null;
    for (int i = 0; i < selectedCells.length; i++) {
      for (int j = 0; j < selectedCells[i].length; j++) {
        selectedCells[i][j] = false;
      }
    }
  }

  void _pauseGame() {
    setState(() {
      isPaused = !isPaused;
    });
  }

  void _showHint() {
    if (isPaused || isGameComplete) return;

    // Find a valid match and highlight it briefly
    for (int i = 0; i < gridData.length; i++) {
      for (int j = 0; j < gridData[i].length; j++) {
        if (gridData[i][j] != null && !matchedCells[i][j]) {
          for (int x = 0; x < gridData.length; x++) {
            for (int y = 0; y < gridData[x].length; y++) {
              if (x == i && y == j) continue;
              if (gridData[x][y] != null && !matchedCells[x][y]) {
                if (_isValidMatch(gridData[i][j]!, gridData[x][y]!)) {
                  // Show hint by briefly highlighting these cells
                  _showHintAnimation(i, j, x, y);
                  return;
                }
              }
            }
          }
        }
      }
    }

    // No valid moves found
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('No valid moves available. Add a new row!'),
        backgroundColor: AppTheme.accentOrange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showHintAnimation(int row1, int col1, int row2, int col2) {
    setState(() {
      selectedCells[row1][col1] = true;
      selectedCells[row2][col2] = true;
    });

    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          selectedCells[row1][col1] = false;
          selectedCells[row2][col2] = false;
        });
      }
    });
  }

  void _addRow() {
    if (isPaused || isGameComplete) return;

    // Find the first empty row and populate it
    for (int i = 0; i < gridData.length; i++) {
      bool isEmptyRow = true;
      for (int j = 0; j < gridData[i].length; j++) {
        if (gridData[i][j] != null) {
          isEmptyRow = false;
          break;
        }
      }

      if (isEmptyRow) {
        setState(() {
          // Generate random numbers for the new row
          final random = Random();
          for (int j = 0; j < gridData[i].length - 2; j++) {
            gridData[i][j] = random.nextInt(9) + 1;
          }
        });
        break;
      }
    }
  }

  void _restartLevel() {
    gameTimer?.cancel();
    _initializeGame();
    _startTimer();
    setState(() {});
  }

  void _quitToMenu() {
    gameTimer?.cancel();
    Navigator.pushReplacementNamed(context, '/level-selection');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          Column(
            children: [
              // Status bar spacing
              SizedBox(height: MediaQuery.of(context).padding.top),

              // Header with level, timer, and controls
              GameHeaderWidget(
                currentLevel: currentLevel,
                remainingSeconds: remainingSeconds,
                isPaused: isPaused,
                onPause: _pauseGame,
                onHint: _showHint,
              ),

              // Game statistics
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatCard(
                        'Moves', moveCount.toString(), AppTheme.primaryBlue),
                    _buildStatCard('Matches', matchCount.toString(),
                        AppTheme.successGreen),
                  ],
                ),
              ),

              // Main game grid - now takes all available space
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: Center(
                    child: GameGridWidget(
                      gridData: gridData,
                      selectedCells: selectedCells,
                      matchedCells: matchedCells,
                      onCellTap: _onCellTap,
                    ),
                  ),
                ),
              ),

              // Game instruction text
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                child: Text(
                  'Tap cells that are equal or sum to 10',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textCharcoal,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Add row button
              AddRowButtonWidget(
                onAddRow: _addRow,
                isEnabled: !isPaused && !isGameComplete,
              ),
            ],
          ),

          // Pause modal overlay
          if (isPaused)
            PauseModalWidget(
              onResume: _pauseGame,
              onRestart: _restartLevel,
              onQuit: _quitToMenu,
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: color.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
