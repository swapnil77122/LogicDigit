import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class LevelCardWidget extends StatelessWidget {
  final Map<String, dynamic> levelData;
  final Color tierColor;
  final VoidCallback? onTap;

  const LevelCardWidget({
    Key? key,
    required this.levelData,
    required this.tierColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isUnlocked = levelData['isUnlocked'] as bool? ?? false;
    final isCompleted = levelData['isCompleted'] as bool? ?? false;
    final levelNumber = levelData['levelNumber'] as int? ?? 1;
    final starRating = levelData['starRating'] as int? ?? 0;
    final bestScore = levelData['bestScore'] as int? ?? 0;

    return GestureDetector(
      onTap: isUnlocked ? onTap : null,
      onLongPress: isUnlocked && isCompleted
          ? () => _showLevelStatistics(context)
          : null,
      child: Container(
        width: 35.w,
        margin: EdgeInsets.only(right: 3.w),
        decoration: BoxDecoration(
          color: isUnlocked
              ? AppTheme.lightTheme.cardColor
              : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isUnlocked
                ? tierColor.withValues(alpha: 0.3)
                : AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
            width: 1.5,
          ),
          boxShadow: isUnlocked
              ? [
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            // Level Header
            Container(
              height: 8.h,
              decoration: BoxDecoration(
                color: isUnlocked
                    ? tierColor.withValues(alpha: 0.1)
                    : AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.05),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Center(
                child: isUnlocked
                    ? _buildLevelIcon(isCompleted)
                    : CustomIconWidget(
                        iconName: 'lock',
                        color: AppTheme.lightTheme.colorScheme.outline,
                        size: 32,
                      ),
              ),
            ),

            // Level Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(3.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Level Number
                    Text(
                      'Level $levelNumber',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isUnlocked
                            ? AppTheme.textHighEmphasisLight
                            : AppTheme.textDisabledLight,
                      ),
                    ),

                    // Star Rating (if completed)
                    if (isCompleted) ...[
                      SizedBox(height: 1.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return CustomIconWidget(
                            iconName:
                                index < starRating ? 'star' : 'star_border',
                            color: index < starRating
                                ? AppTheme.accentOrange
                                : AppTheme.lightTheme.colorScheme.outline,
                            size: 16,
                          );
                        }),
                      ),
                    ],

                    // Best Score (if completed)
                    if (isCompleted && bestScore > 0) ...[
                      SizedBox(height: 1.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: AppTheme.successGreen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Best: $bestScore',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelIcon(bool isCompleted) {
    if (isCompleted) {
      return Container(
        width: 12.w,
        height: 12.w,
        decoration: BoxDecoration(
          color: AppTheme.successGreen,
          shape: BoxShape.circle,
        ),
        child: CustomIconWidget(
          iconName: 'check',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 24,
        ),
      );
    } else {
      return Container(
        width: 12.w,
        height: 12.w,
        decoration: BoxDecoration(
          color: tierColor,
          shape: BoxShape.circle,
        ),
        child: CustomIconWidget(
          iconName: 'extension',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 24,
        ),
      );
    }
  }

  void _showLevelStatistics(BuildContext context) {
    final attempts = levelData['attempts'] as int? ?? 0;
    final bestTime = levelData['bestTime'] as String? ?? '0:00';
    final completionPercentage = levelData['completionPercentage'] as int? ?? 0;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Level ${levelData['levelNumber']} Statistics',
          style: AppTheme.lightTheme.textTheme.titleMedium,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatRow('Attempts:', '$attempts'),
            SizedBox(height: 1.h),
            _buildStatRow('Best Time:', bestTime),
            SizedBox(height: 1.h),
            _buildStatRow('Completion:', '$completionPercentage%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textMediumEmphasisLight,
          ),
        ),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textHighEmphasisLight,
          ),
        ),
      ],
    );
  }
}
