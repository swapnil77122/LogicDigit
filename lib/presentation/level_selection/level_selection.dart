import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/difficulty_tier_widget.dart';
import './widgets/empty_progress_widget.dart';
import './widgets/game_tab_bar.dart';
import './widgets/level_preview_modal.dart';

class LevelSelection extends StatefulWidget {
  const LevelSelection({Key? key}) : super(key: key);

  @override
  State<LevelSelection> createState() => _LevelSelectionState();
}

class _LevelSelectionState extends State<LevelSelection>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isRefreshing = false;
  Map<String, dynamic>? _selectedLevel;

  // Mock data for levels
  final List<Map<String, dynamic>> _beginnerLevels = [
    {
      "levelNumber": 1,
      "isUnlocked": true,
      "isCompleted": true,
      "starRating": 3,
      "bestScore": 850,
      "gridSize": "3x3",
      "timeLimit": "2:00",
      "difficulty": "Beginner",
      "attempts": 3,
      "bestTime": "1:24",
      "completionPercentage": 95,
    },
    {
      "levelNumber": 2,
      "isUnlocked": true,
      "isCompleted": true,
      "starRating": 2,
      "bestScore": 720,
      "gridSize": "3x4",
      "timeLimit": "2:00",
      "difficulty": "Beginner",
      "attempts": 5,
      "bestTime": "1:45",
      "completionPercentage": 87,
    },
    {
      "levelNumber": 3,
      "isUnlocked": true,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "4x4",
      "timeLimit": "2:00",
      "difficulty": "Beginner",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
    {
      "levelNumber": 4,
      "isUnlocked": true,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "4x4",
      "timeLimit": "2:00",
      "difficulty": "Beginner",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
    {
      "levelNumber": 5,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "4x5",
      "timeLimit": "2:00",
      "difficulty": "Beginner",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
  ];

  final List<Map<String, dynamic>> _intermediateLevels = [
    {
      "levelNumber": 6,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "5x5",
      "timeLimit": "2:00",
      "difficulty": "Intermediate",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
    {
      "levelNumber": 7,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "5x6",
      "timeLimit": "2:00",
      "difficulty": "Intermediate",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
    {
      "levelNumber": 8,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "6x6",
      "timeLimit": "2:00",
      "difficulty": "Intermediate",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
  ];

  final List<Map<String, dynamic>> _advancedLevels = [
    {
      "levelNumber": 9,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "6x7",
      "timeLimit": "2:00",
      "difficulty": "Advanced",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
    {
      "levelNumber": 10,
      "isUnlocked": false,
      "isCompleted": false,
      "starRating": 0,
      "bestScore": 0,
      "gridSize": "7x7",
      "timeLimit": "2:00",
      "difficulty": "Advanced",
      "attempts": 0,
      "bestTime": "0:00",
      "completionPercentage": 0,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 8.w,
              height: 8.w,
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: 'extension',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 20,
              ),
            ),
            SizedBox(width: 3.w),
            Text(
              'LogicDigits',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.textHighEmphasisLight,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/settings'),
            icon: CustomIconWidget(
              iconName: 'settings',
              color: AppTheme.textHighEmphasisLight,
              size: 24,
            ),
          ),
        ],
        bottom: GameTabBar(tabController: _tabController),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGameTab(),
          _buildLevelsTab(),
          _buildSettingsTab(),
        ],
      ),
      floatingActionButton: _buildContinueGameFAB(),
    );
  }

  Widget _buildGameTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'sports_esports',
            color: AppTheme.primaryBlue,
            size: 80,
          ),
          SizedBox(height: 2.h),
          Text(
            'Game Overview',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.textHighEmphasisLight,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Switch to Levels tab to start playing',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelsTab() {
    final hasAnyProgress =
        _beginnerLevels.any((level) => level['isCompleted'] == true) ||
            _intermediateLevels.any((level) => level['isCompleted'] == true) ||
            _advancedLevels.any((level) => level['isCompleted'] == true);

    if (!hasAnyProgress) {
      return EmptyProgressWidget(
        onStartJourney: () => _showLevelPreview(_beginnerLevels.first),
      );
    }

    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 2.h),

            // Overall Progress Header
            Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryBlue.withValues(alpha: 0.1),
                    AppTheme.accentOrange.withValues(alpha: 0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Progress',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textHighEmphasisLight,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '${_getTotalCompletedLevels()} of ${_getTotalLevels()} levels completed',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.textMediumEmphasisLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 16.w,
                    height: 16.w,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppTheme.primaryBlue,
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${(_getTotalCompletedLevels() / _getTotalLevels() * 100).toInt()}%',
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 3.h),

            // Difficulty Tiers
            DifficultyTierWidget(
              tierName: 'Beginner',
              levels: _beginnerLevels,
              tierColor: AppTheme.successGreen,
              onLevelTap: () => _showLevelPreview(_beginnerLevels.first),
            ),

            DifficultyTierWidget(
              tierName: 'Intermediate',
              levels: _intermediateLevels,
              tierColor: AppTheme.accentOrange,
              onLevelTap: () => _showLevelPreview(_intermediateLevels.first),
            ),

            DifficultyTierWidget(
              tierName: 'Advanced',
              levels: _advancedLevels,
              tierColor: AppTheme.alertRed,
              onLevelTap: () => _showLevelPreview(_advancedLevels.first),
            ),

            SizedBox(height: 10.h), // Space for FAB
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'settings',
            color: AppTheme.primaryBlue,
            size: 80,
          ),
          SizedBox(height: 2.h),
          Text(
            'Settings',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.textHighEmphasisLight,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Game settings and preferences',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
          SizedBox(height: 4.h),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/settings'),
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Widget? _buildContinueGameFAB() {
    // Show FAB only on levels tab and if there's progress
    if (_tabController.index != 1) return null;

    final hasProgress =
        _beginnerLevels.any((level) => level['isCompleted'] == true);
    if (!hasProgress) return null;

    return FloatingActionButton.extended(
      onPressed: () => Navigator.pushNamed(context, '/game-board'),
      backgroundColor: AppTheme.accentOrange,
      foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
      icon: CustomIconWidget(
        iconName: 'play_arrow',
        color: AppTheme.lightTheme.colorScheme.onPrimary,
        size: 24,
      ),
      label: Text(
        'Continue Game',
        style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _showLevelPreview(Map<String, dynamic> levelData) {
    final isUnlocked = levelData['isUnlocked'] as bool? ?? false;
    if (!isUnlocked) return;

    showDialog(
      context: context,
      builder: (context) => LevelPreviewModal(
        levelData: levelData,
        tierColor:
            _getTierColor(levelData['difficulty'] as String? ?? 'Beginner'),
        onStartGame: () => _startGame(levelData),
      ),
    );
  }

  void _startGame(Map<String, dynamic> levelData) {
    Navigator.pushNamed(context, '/game-board');
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate sync delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });
  }

  Color _getTierColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return AppTheme.successGreen;
      case 'intermediate':
        return AppTheme.accentOrange;
      case 'advanced':
        return AppTheme.alertRed;
      default:
        return AppTheme.primaryBlue;
    }
  }

  int _getTotalCompletedLevels() {
    int completed = 0;
    completed += (_beginnerLevels as List)
        .where((level) => level['isCompleted'] == true)
        .length;
    completed += (_intermediateLevels as List)
        .where((level) => level['isCompleted'] == true)
        .length;
    completed += (_advancedLevels as List)
        .where((level) => level['isCompleted'] == true)
        .length;
    return completed;
  }

  int _getTotalLevels() {
    return _beginnerLevels.length +
        _intermediateLevels.length +
        _advancedLevels.length;
  }
}
