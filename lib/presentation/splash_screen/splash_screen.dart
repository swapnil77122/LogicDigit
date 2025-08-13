import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _loadingAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _loadingAnimation;

  bool _isInitializing = true;
  double _initializationProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Loading animation controller
    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.easeInOut,
    ));

    // Loading progress animation
    _loadingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start logo animation
    _logoAnimationController.forward();
  }

  Future<void> _initializeApp() async {
    try {
      // Hide system status bar for full-screen experience
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

      // Start loading animation
      _loadingAnimationController.forward();

      // Simulate initialization tasks with progress updates
      await _performInitializationTasks();

      // Wait for minimum splash duration
      await Future.delayed(const Duration(milliseconds: 500));

      // Navigate to appropriate screen based on user state
      await _navigateToNextScreen();
    } catch (e) {
      // Handle initialization errors gracefully
      await _handleInitializationError();
    }
  }

  Future<void> _performInitializationTasks() async {
    final tasks = [
      _loadSavedGameState,
      _checkLevelProgression,
      _prepareGridLayouts,
      _initializeSoundSystem,
      _validateAssets,
    ];

    for (int i = 0; i < tasks.length; i++) {
      await tasks[i]();
      setState(() {
        _initializationProgress = (i + 1) / tasks.length;
      });
      await Future.delayed(const Duration(milliseconds: 200));
    }
  }

  Future<void> _loadSavedGameState() async {
    // Simulate loading saved game state
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> _checkLevelProgression() async {
    // Simulate checking level progression
    await Future.delayed(const Duration(milliseconds: 250));
  }

  Future<void> _prepareGridLayouts() async {
    // Simulate preparing grid layouts
    await Future.delayed(const Duration(milliseconds: 200));
  }

  Future<void> _initializeSoundSystem() async {
    // Simulate initializing sound system
    await Future.delayed(const Duration(milliseconds: 150));
  }

  Future<void> _validateAssets() async {
    // Simulate validating assets
    await Future.delayed(const Duration(milliseconds: 100));
  }

  Future<void> _navigateToNextScreen() async {
    setState(() {
      _isInitializing = false;
    });

    // Restore system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    // Add haptic feedback
    HapticFeedback.lightImpact();

    // Determine navigation destination based on user state
    String nextRoute = _determineNextRoute();

    // Navigate with fade transition
    await Future.delayed(const Duration(milliseconds: 300));

    if (mounted) {
      Navigator.pushReplacementNamed(context, nextRoute);
    }
  }

  String _determineNextRoute() {
    // Mock logic to determine next screen
    // In a real app, this would check actual saved data
    final hasPlayedBefore = false; // Mock: check if user has played before
    final hasActiveSession =
        false; // Mock: check if user has active game session
    final needsTutorial = true; // Mock: check if user needs tutorial

    if (hasActiveSession) {
      return '/game-board';
    } else if (hasPlayedBefore && !needsTutorial) {
      return '/level-selection';
    } else {
      return '/game-tutorial';
    }
  }

  Future<void> _handleInitializationError() async {
    // Handle corrupted save data or missing assets
    setState(() {
      _isInitializing = false;
    });

    // Show retry option or navigate to fresh start
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/game-tutorial');
    }
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryBlue,
              AppTheme.deepNavy,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 3,
                child: Center(
                  child: AnimatedBuilder(
                    animation: _logoAnimationController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _logoScaleAnimation.value,
                        child: Opacity(
                          opacity: _logoFadeAnimation.value,
                          child: _buildLogo(),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isInitializing) ...[
                      _buildLoadingIndicator(),
                      SizedBox(height: 3.h),
                      _buildLoadingText(),
                    ] else ...[
                      _buildCompletionIndicator(),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: AppTheme.warmWhite,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight.withValues(alpha: 0.3),
            blurRadius: 20.0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Puzzle piece icon representation
          Container(
            width: 15.w,
            height: 15.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryBlue,
                  AppTheme.accentOrange,
                ],
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: 'extension',
                color: AppTheme.warmWhite,
                size: 8.w,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'LogicDigits',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          ),
          Text(
            'Number Puzzle Game',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.mutedPurple,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      width: 60.w,
      height: 0.8.h,
      decoration: BoxDecoration(
        color: AppTheme.warmWhite.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: AnimatedBuilder(
        animation: _loadingAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              Container(
                width: 60.w * _initializationProgress,
                height: 0.8.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.accentOrange,
                      AppTheme.successGreen,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLoadingText() {
    return Text(
      'Initializing game...',
      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
        color: AppTheme.warmWhite.withValues(alpha: 0.8),
        fontSize: 12.sp,
      ),
    );
  }

  Widget _buildCompletionIndicator() {
    return Column(
      children: [
        CustomIconWidget(
          iconName: 'check_circle',
          color: AppTheme.successGreen,
          size: 6.w,
        ),
        SizedBox(height: 1.h),
        Text(
          'Ready to play!',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.warmWhite,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
