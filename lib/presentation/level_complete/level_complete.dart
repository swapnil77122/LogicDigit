import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/achievement_stars_widget.dart';
import './widgets/action_buttons_widget.dart';
import './widgets/celebration_animation_widget.dart';
import './widgets/performance_summary_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/social_sharing_widget.dart';

class LevelComplete extends StatefulWidget {
  const LevelComplete({Key? key}) : super(key: key);

  @override
  State<LevelComplete> createState() => _LevelCompleteState();
}

class _LevelCompleteState extends State<LevelComplete>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  bool _showCelebration = false;
  bool _autoAdvanceEnabled = true;

  // Mock level data - would come from game state in real implementation
  final Map<String, dynamic> levelData = {
    "levelId": 12,
    "completionTime": const Duration(minutes: 1, seconds: 23),
    "totalMoves": 45,
    "score": 2850,
    "hintsUsed": 2,
    "starsEarned": 3,
    "isLastLevel": false,
    "currentTier": 2,
    "totalTiers": 5,
    "totalLevels": 50,
  };

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startCelebration();
    _setupAutoAdvance();
    _triggerHapticFeedback();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startCelebration() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _showCelebration = true;
        });
        _slideController.forward();
      }
    });
  }

  void _setupAutoAdvance() {
    if (_autoAdvanceEnabled && !(levelData["isLastLevel"] as bool)) {
      Future.delayed(const Duration(seconds: 10), () {
        if (mounted && _autoAdvanceEnabled) {
          _navigateToNextLevel();
        }
      });
    }
  }

  void _triggerHapticFeedback() {
    HapticFeedback.mediumImpact();
    Future.delayed(const Duration(milliseconds: 200), () {
      HapticFeedback.lightImpact();
    });
  }

  void _navigateToNextLevel() {
    _autoAdvanceEnabled = false;
    if (levelData["isLastLevel"] as bool) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/level-selection',
        (route) => false,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/game-board');
    }
  }

  void _replayLevel() {
    _autoAdvanceEnabled = false;
    Navigator.pushReplacementNamed(context, '/game-board');
  }

  void _goToLevelSelection() {
    _autoAdvanceEnabled = false;
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/level-selection',
      (route) => false,
    );
  }

  int _calculateStars() {
    final completionTime = levelData["completionTime"] as Duration;
    final hintsUsed = levelData["hintsUsed"] as int;
    final totalMoves = levelData["totalMoves"] as int;

    int stars = 1; // Base star for completion

    // Time bonus (under 90 seconds)
    if (completionTime.inSeconds < 90) stars++;

    // Efficiency bonus (low hints and moves)
    if (hintsUsed <= 1 && totalMoves <= 40) stars++;

    return stars.clamp(1, 3);
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryBlue.withValues(alpha: 0.1),
              AppTheme.neutralGray,
              AppTheme.accentOrange.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Background puzzle piece motifs
              _buildBackgroundMotifs(),

              // Main content
              SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 4.h),

                      // Level completion header
                      _buildCompletionHeader(),

                      SizedBox(height: 3.h),

                      // Achievement stars
                      AchievementStarsWidget(
                        starsEarned: _calculateStars(),
                        maxStars: 3,
                      ),

                      SizedBox(height: 2.h),

                      // Performance summary
                      PerformanceSummaryWidget(
                        completionTime: levelData["completionTime"] as Duration,
                        totalMoves: levelData["totalMoves"] as int,
                        score: levelData["score"] as int,
                        hintsUsed: levelData["hintsUsed"] as int,
                      ),

                      SizedBox(height: 2.h),

                      // Progress indicator
                      ProgressIndicatorWidget(
                        currentLevel: levelData["levelId"] as int,
                        totalLevels: levelData["totalLevels"] as int,
                        currentTier: levelData["currentTier"] as int,
                        totalTiers: levelData["totalTiers"] as int,
                      ),

                      SizedBox(height: 2.h),

                      // Social sharing
                      SocialSharingWidget(
                        level: levelData["levelId"] as int,
                        score: levelData["score"] as int,
                        stars: _calculateStars(),
                        completionTime: levelData["completionTime"] as Duration,
                      ),

                      SizedBox(height: 3.h),

                      // Action buttons
                      ActionButtonsWidget(
                        onNextLevel: _navigateToNextLevel,
                        onReplayLevel: _replayLevel,
                        onLevelSelect: _goToLevelSelection,
                        isLastLevel: levelData["isLastLevel"] as bool,
                      ),

                      SizedBox(height: 2.h),

                      // Auto-advance indicator
                      if (_autoAdvanceEnabled &&
                          !(levelData["isLastLevel"] as bool))
                        _buildAutoAdvanceIndicator(),

                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),

              // Celebration animation overlay
              CelebrationAnimationWidget(
                isVisible: _showCelebration,
                onAnimationComplete: () {
                  // Animation completed
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundMotifs() {
    return Positioned.fill(
      child: CustomPaint(
        painter: PuzzlePiecePainter(),
      ),
    );
  }

  Widget _buildCompletionHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Column(
        children: [
          Text(
            'Level Complete!',
            style: AppTheme.lightTheme.textTheme.displaySmall?.copyWith(
              color: AppTheme.primaryBlue,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Text(
            'Level ${levelData["levelId"]}',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textCharcoal,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.successGreen,
                  AppTheme.successGreen.withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.successGreen.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              'Congratulations!',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.warmWhite,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoAdvanceIndicator() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w),
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.primaryBlue.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'info',
            color: AppTheme.primaryBlue,
            size: 4.w,
          ),
          SizedBox(width: 2.w),
          Text(
            'Auto-advancing to next level in 10 seconds',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}

class PuzzlePiecePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primaryBlue.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;

    // Draw subtle puzzle piece shapes in background
    final path = Path();

    // Top left puzzle piece
    path.moveTo(size.width * 0.1, size.height * 0.1);
    path.lineTo(size.width * 0.25, size.height * 0.1);
    path.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.05,
      size.width * 0.35,
      size.height * 0.1,
    );
    path.lineTo(size.width * 0.4, size.height * 0.1);
    path.lineTo(size.width * 0.4, size.height * 0.25);
    path.lineTo(size.width * 0.1, size.height * 0.25);
    path.close();

    canvas.drawPath(path, paint);

    // Bottom right puzzle piece
    paint.color = AppTheme.accentOrange.withValues(alpha: 0.03);
    final path2 = Path();
    path2.moveTo(size.width * 0.6, size.height * 0.75);
    path2.lineTo(size.width * 0.9, size.height * 0.75);
    path2.lineTo(size.width * 0.9, size.height * 0.9);
    path2.lineTo(size.width * 0.75, size.height * 0.9);
    path2.quadraticBezierTo(
      size.width * 0.7,
      size.height * 0.95,
      size.width * 0.65,
      size.height * 0.9,
    );
    path2.lineTo(size.width * 0.6, size.height * 0.9);
    path2.close();

    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
