import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class ActionButtonsWidget extends StatelessWidget {
  final VoidCallback onNextLevel;
  final VoidCallback onReplayLevel;
  final VoidCallback onLevelSelect;
  final bool isLastLevel;

  const ActionButtonsWidget({
    Key? key,
    required this.onNextLevel,
    required this.onReplayLevel,
    required this.onLevelSelect,
    this.isLastLevel = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      child: Column(
        children: [
          // Primary action button
          SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton.icon(
              onPressed: onNextLevel,
              icon: CustomIconWidget(
                iconName: isLastLevel ? 'home' : 'arrow_forward',
                color: AppTheme.warmWhite,
                size: 5.w,
              ),
              label: Text(
                isLastLevel ? 'Back to Home' : 'Next Level',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.warmWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: AppTheme.warmWhite,
                elevation: 4,
                shadowColor: AppTheme.primaryBlue.withValues(alpha: 0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          // Secondary action buttons
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 5.h,
                  child: OutlinedButton.icon(
                    onPressed: onReplayLevel,
                    icon: CustomIconWidget(
                      iconName: 'replay',
                      color: AppTheme.accentOrange,
                      size: 4.w,
                    ),
                    label: Text(
                      'Replay',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.accentOrange,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.accentOrange,
                      side: BorderSide(
                        color: AppTheme.accentOrange,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: SizedBox(
                  height: 5.h,
                  child: OutlinedButton.icon(
                    onPressed: onLevelSelect,
                    icon: CustomIconWidget(
                      iconName: 'grid_view',
                      color: AppTheme.mutedPurple,
                      size: 4.w,
                    ),
                    label: Text(
                      'Levels',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.mutedPurple,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.mutedPurple,
                      side: BorderSide(
                        color: AppTheme.mutedPurple,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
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
