import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/animated_finger_gesture.dart';
import './widgets/tutorial_demo_grid.dart';
import './widgets/tutorial_instruction_card.dart';
import './widgets/tutorial_navigation_buttons.dart';
import './widgets/tutorial_progress_dots.dart';

class GameTutorial extends StatefulWidget {
  const GameTutorial({Key? key}) : super(key: key);

  @override
  State<GameTutorial> createState() => _GameTutorialState();
}

class _GameTutorialState extends State<GameTutorial>
    with TickerProviderStateMixin {
  int _currentStage = 0;
  final int _totalStages = 3;

  late AnimationController _celebrationController;
  late Animation<double> _celebrationAnimation;

  // Tutorial data
  final List<Map<String, dynamic>> _tutorialStages = [
    {
      "title": "Welcome to LogicDigits!",
      "description":
          "Tap on any cell with a number to select it. Selected cells will have a blue highlight border.",
      "highlightText": "blue highlight",
      "demoGrid": [
        [3, null, 7],
        [null, 4, null],
        [6, null, 3],
      ],
      "showGesture": true,
      "gestureStart": const Offset(50, 50),
      "gestureEnd": const Offset(50, 50),
    },
    {
      "title": "Match Equal Numbers",
      "description":
          "Select two cells with the same number to make a match. Watch them fade when matched successfully!",
      "highlightText": "same number",
      "demoGrid": [
        [3, null, 7],
        [null, 4, null],
        [6, null, 3],
      ],
      "showGesture": true,
      "gestureStart": const Offset(50, 50),
      "gestureEnd": const Offset(250, 250),
    },
    {
      "title": "Sum to 10 Rule",
      "description":
          "You can also match two numbers that add up to 10. Try selecting 4 and 6 to see this in action!",
      "highlightText": "add up to 10",
      "demoGrid": [
        [3, null, 7],
        [null, 4, null],
        [6, null, 3],
      ],
      "showGesture": true,
      "gestureStart": const Offset(150, 150),
      "gestureEnd": const Offset(50, 250),
    },
  ];

  // Grid state
  List<List<int?>> _gridData = [];
  List<List<bool>> _selectedCells = [];
  List<List<bool>> _matchedCells = [];
  List<Offset> _selectedPositions = [];
  bool _showInvalidFeedback = false;
  bool _showGesture = false;
  Offset _gestureStart = Offset.zero;
  Offset _gestureEnd = Offset.zero;

  @override
  void initState() {
    super.initState();
    _initializeGrid();
    _setupAnimations();
    _startCurrentStage();
  }

  void _setupAnimations() {
    _celebrationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _celebrationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _celebrationController,
      curve: Curves.elasticOut,
    ));
  }

  void _initializeGrid() {
    final currentStageData = _tutorialStages[_currentStage];
    _gridData = (currentStageData["demoGrid"] as List<List<int?>>)
        .map((row) => List<int?>.from(row))
        .toList();

    _selectedCells = List.generate(3, (i) => List.generate(3, (j) => false));
    _matchedCells = List.generate(3, (i) => List.generate(3, (j) => false));
    _selectedPositions.clear();
    _showInvalidFeedback = false;
  }

  void _startCurrentStage() {
    final currentStageData = _tutorialStages[_currentStage];

    setState(() {
      _showGesture = currentStageData["showGesture"] ?? false;
      _gestureStart = currentStageData["gestureStart"] ?? Offset.zero;
      _gestureEnd = currentStageData["gestureEnd"] ?? Offset.zero;
    });

    // Auto-demonstrate for certain stages
    if (_currentStage == 0) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          _onCellTap(0, 0); // Auto-select first cell for demonstration
        }
      });
    }
  }

  void _onCellTap(int row, int col) {
    if (_gridData[row][col] == null || _matchedCells[row][col]) return;

    HapticFeedback.lightImpact();

    setState(() {
      // Clear previous selection if starting new selection
      if (_selectedPositions.length >= 2) {
        _clearSelection();
      }

      // Toggle selection
      if (_selectedCells[row][col]) {
        _selectedCells[row][col] = false;
        _selectedPositions.removeWhere((pos) => pos.dx == row && pos.dy == col);
      } else {
        _selectedCells[row][col] = true;
        _selectedPositions.add(Offset(row.toDouble(), col.toDouble()));
      }

      // Check for matches when two cells are selected
      if (_selectedPositions.length == 2) {
        _checkMatch();
      }
    });
  }

  void _checkMatch() {
    if (_selectedPositions.length != 2) return;

    final pos1 = _selectedPositions[0];
    final pos2 = _selectedPositions[1];

    final value1 = _gridData[pos1.dx.toInt()][pos1.dy.toInt()]!;
    final value2 = _gridData[pos2.dx.toInt()][pos2.dy.toInt()]!;

    bool isValidMatch = false;

    // Check for equal numbers or sum to 10
    if (value1 == value2 || value1 + value2 == 10) {
      isValidMatch = true;
    }

    if (isValidMatch) {
      _handleValidMatch();
    } else {
      _handleInvalidMatch();
    }
  }

  void _handleValidMatch() {
    HapticFeedback.mediumImpact();

    setState(() {
      for (final pos in _selectedPositions) {
        _matchedCells[pos.dx.toInt()][pos.dy.toInt()] = true;
        _selectedCells[pos.dx.toInt()][pos.dy.toInt()] = false;
      }
      _selectedPositions.clear();
    });

    // Auto-advance to next stage after successful match
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted && _currentStage < _totalStages - 1) {
        _nextStage();
      }
    });
  }

  void _handleInvalidMatch() {
    HapticFeedback.heavyImpact();

    setState(() {
      _showInvalidFeedback = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _showInvalidFeedback = false;
          _clearSelection();
        });
      }
    });
  }

  void _clearSelection() {
    for (final pos in _selectedPositions) {
      _selectedCells[pos.dx.toInt()][pos.dy.toInt()] = false;
    }
    _selectedPositions.clear();
  }

  void _nextStage() {
    if (_currentStage < _totalStages - 1) {
      setState(() {
        _currentStage++;
      });
      _initializeGrid();
      _startCurrentStage();
    } else {
      _completeTutorial();
    }
  }

  void _previousStage() {
    if (_currentStage > 0) {
      setState(() {
        _currentStage--;
      });
      _initializeGrid();
      _startCurrentStage();
    }
  }

  void _completeTutorial() {
    _celebrationController.forward();

    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/level-selection');
      }
    });
  }

  void _skipTutorial() {
    Navigator.pushReplacementNamed(context, '/level-selection');
  }

  @override
  void dispose() {
    _celebrationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentStageData = _tutorialStages[_currentStage];

    return Scaffold(
      backgroundColor: AppTheme.neutralGray,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header with skip button
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tutorial',
                        style: AppTheme.lightTheme.textTheme.headlineSmall
                            ?.copyWith(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: _skipTutorial,
                        child: Text(
                          'Skip',
                          style: AppTheme.lightTheme.textTheme.labelLarge
                              ?.copyWith(
                            color: AppTheme.mutedPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Progress dots
                TutorialProgressDots(
                  currentStage: _currentStage,
                  totalStages: _totalStages,
                ),

                SizedBox(height: 4.h),

                // Demo grid with gesture overlay
                Expanded(
                  flex: 3,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      TutorialDemoGrid(
                        currentStage: _currentStage,
                        onCellTap: _onCellTap,
                        gridData: _gridData,
                        selectedCells: _selectedCells,
                        matchedCells: _matchedCells,
                        showInvalidFeedback: _showInvalidFeedback,
                      ),
                      AnimatedFingerGesture(
                        startPosition: _gestureStart,
                        endPosition: _gestureEnd,
                        isVisible: _showGesture && _currentStage > 0,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 2.h),

                // Instruction card
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    child: TutorialInstructionCard(
                      title: currentStageData["title"],
                      description: currentStageData["description"],
                      highlightText: currentStageData["highlightText"],
                    ),
                  ),
                ),

                // Navigation buttons
                TutorialNavigationButtons(
                  showPrevious: _currentStage > 0,
                  showNext: true,
                  onPrevious: _previousStage,
                  onNext: _currentStage < _totalStages - 1
                      ? _nextStage
                      : _completeTutorial,
                  nextButtonText: _currentStage < _totalStages - 1
                      ? 'Next'
                      : 'Start Playing!',
                ),

                SizedBox(height: 2.h),
              ],
            ),

            // Celebration overlay
            AnimatedBuilder(
              animation: _celebrationAnimation,
              builder: (context, child) {
                if (_celebrationAnimation.value == 0) {
                  return const SizedBox.shrink();
                }

                return Container(
                  color: AppTheme.primaryBlue
                      .withValues(alpha: 0.9 * _celebrationAnimation.value),
                  child: Center(
                    child: Transform.scale(
                      scale: _celebrationAnimation.value,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'celebration',
                            color: AppTheme.accentOrange,
                            size: 20.w,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'Tutorial Complete!',
                            style: AppTheme.lightTheme.textTheme.headlineMedium
                                ?.copyWith(
                              color: AppTheme.warmWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'Ready to start your puzzle journey?',
                            style: AppTheme.lightTheme.textTheme.bodyLarge
                                ?.copyWith(
                              color: AppTheme.warmWhite.withValues(alpha: 0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
