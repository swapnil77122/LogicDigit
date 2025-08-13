import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class GameTimerWidget extends StatelessWidget {
  final int remainingSeconds;
  final bool isPaused;

  const GameTimerWidget({
    super.key,
    required this.remainingSeconds,
    required this.isPaused,
  });

  @override
  Widget build(BuildContext context) {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    final timeString =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    Color timerColor;
    if (remainingSeconds > 60) {
      timerColor = AppTheme.successGreen;
    } else if (remainingSeconds > 30) {
      timerColor = AppTheme.accentOrange;
    } else {
      timerColor = AppTheme.alertRed;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: timerColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: timerColor,
          width: 2.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: isPaused ? 'pause' : 'timer',
            color: timerColor,
            size: 20,
          ),
          SizedBox(width: 2.w),
          Text(
            timeString,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              color: timerColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
