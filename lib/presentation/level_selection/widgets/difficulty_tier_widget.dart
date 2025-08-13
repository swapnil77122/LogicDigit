import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import './level_card_widget.dart';

class DifficultyTierWidget extends StatelessWidget {
  final String tierName;
  final List<Map<String, dynamic>> levels;
  final Color tierColor;
  final VoidCallback? onLevelTap;

  const DifficultyTierWidget({
    Key? key,
    required this.tierName,
    required this.levels,
    required this.tierColor,
    this.onLevelTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final completedLevels =
        (levels as List).where((level) => level['isCompleted'] == true).length;
    final totalLevels = levels.length;
    final progressPercentage =
        totalLevels > 0 ? (completedLevels / totalLevels) : 0.0;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tier Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            decoration: BoxDecoration(
              color: tierColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: tierColor.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: tierColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomIconWidget(
                    iconName: _getTierIcon(),
                    color: AppTheme.lightTheme.colorScheme.onPrimary,
                    size: 20,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tierName,
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: tierColor,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        '$completedLevels of $totalLevels completed',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textMediumEmphasisLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${(progressPercentage * 100).toInt()}%',
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: tierColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.h),

          // Progress Bar
          Container(
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            height: 0.8.h,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progressPercentage,
              child: Container(
                decoration: BoxDecoration(
                  color: tierColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),

          // Level Cards
          SizedBox(
            height: 20.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              itemCount: levels.length,
              itemBuilder: (context, index) {
                final level = levels[index];
                return LevelCardWidget(
                  levelData: level,
                  tierColor: tierColor,
                  onTap: () => onLevelTap?.call(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getTierIcon() {
    switch (tierName.toLowerCase()) {
      case 'beginner':
        return 'star_border';
      case 'intermediate':
        return 'star_half';
      case 'advanced':
        return 'star';
      default:
        return 'star_border';
    }
  }
}
