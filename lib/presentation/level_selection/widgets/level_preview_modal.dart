import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class LevelPreviewModal extends StatelessWidget {
  final Map<String, dynamic> levelData;
  final Color tierColor;
  final VoidCallback? onStartGame;

  const LevelPreviewModal({
    Key? key,
    required this.levelData,
    required this.tierColor,
    this.onStartGame,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final levelNumber = levelData['levelNumber'] as int? ?? 1;
    final gridSize = levelData['gridSize'] as String? ?? '4x4';
    final timeLimit = levelData['timeLimit'] as String? ?? '2:00';
    final bestScore = levelData['bestScore'] as int? ?? 0;
    final difficulty = levelData['difficulty'] as String? ?? 'Beginner';

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        width: 85.w,
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Container(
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
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Level $levelNumber',
                        style: AppTheme.lightTheme.textTheme.headlineSmall
                            ?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textHighEmphasisLight,
                        ),
                      ),
                      Text(
                        difficulty,
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: tierColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.textMediumEmphasisLight,
                    size: 24,
                  ),
                ),
              ],
            ),

            SizedBox(height: 3.h),

            // Level Details
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    'Grid Size',
                    gridSize,
                    'grid_view',
                    AppTheme.primaryBlue,
                  ),
                  SizedBox(height: 2.h),
                  _buildDetailRow(
                    'Time Limit',
                    timeLimit,
                    'timer',
                    AppTheme.accentOrange,
                  ),
                  if (bestScore > 0) ...[
                    SizedBox(height: 2.h),
                    _buildDetailRow(
                      'Best Score',
                      '$bestScore',
                      'star',
                      AppTheme.successGreen,
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(height: 4.h),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      side: BorderSide(color: tierColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: tierColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onStartGame?.call();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tierColor,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Start Game',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
      String label, String value, String iconName, Color color) {
    return Row(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: iconName,
            color: color,
            size: 20,
          ),
        ),
        SizedBox(width: 4.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textMediumEmphasisLight,
                ),
              ),
              Text(
                value,
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textHighEmphasisLight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
