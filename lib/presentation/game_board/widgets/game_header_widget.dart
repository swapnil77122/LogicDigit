import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import './game_timer_widget.dart';

class GameHeaderWidget extends StatelessWidget {
  final int currentLevel;
  final int remainingSeconds;
  final bool isPaused;
  final VoidCallback onPause;
  final VoidCallback onHint;

  const GameHeaderWidget({
    super.key,
    required this.currentLevel,
    required this.remainingSeconds,
    required this.isPaused,
    required this.onPause,
    required this.onHint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Level indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.8.h),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(
                color: AppTheme.primaryBlue,
                width: 2.0,
              ),
            ),
            child: Text(
              'Level $currentLevel',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Timer
          GameTimerWidget(
            remainingSeconds: remainingSeconds,
            isPaused: isPaused,
          ),

          // Control buttons
          Row(
            children: [
              GestureDetector(
                onTap: onPause,
                child: Container(
                  padding: EdgeInsets.all(1.5.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8.0),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.shadowLight,
                        blurRadius: 4.0,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: CustomIconWidget(
                    iconName: isPaused ? 'play_arrow' : 'pause',
                    color: AppTheme.textCharcoal,
                    size: 20,
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              GestureDetector(
                onTap: onHint,
                child: Container(
                  padding: EdgeInsets.all(1.5.w),
                  decoration: BoxDecoration(
                    color: AppTheme.accentOrange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: AppTheme.accentOrange,
                      width: 2.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentOrange.withValues(alpha: 0.3),
                        blurRadius: 8.0,
                        spreadRadius: 1.0,
                      ),
                    ],
                  ),
                  child: CustomIconWidget(
                    iconName: 'lightbulb',
                    color: AppTheme.accentOrange,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
