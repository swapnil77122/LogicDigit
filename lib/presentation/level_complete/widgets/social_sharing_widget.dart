import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class SocialSharingWidget extends StatelessWidget {
  final int level;
  final int score;
  final int stars;
  final Duration completionTime;

  const SocialSharingWidget({
    Key? key,
    required this.level,
    required this.score,
    required this.stars,
    required this.completionTime,
  }) : super(key: key);

  String _formatTime(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _shareScore(BuildContext context) {
    final shareText = '''🎯 Just completed Level $level in LogicDigits!
⭐ Stars: $stars/3
🏆 Score: $score points
⏱️ Time: ${_formatTime(completionTime)}

Challenge yourself with this amazing number puzzle game! 🧩
#LogicDigits #PuzzleGame #NumberGame''';

    Clipboard.setData(ClipboardData(text: shareText)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Score copied to clipboard! Share it anywhere!',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.warmWhite,
            ),
          ),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
      child: SizedBox(
        width: double.infinity,
        height: 5.h,
        child: TextButton.icon(
          onPressed: () => _shareScore(context),
          icon: CustomIconWidget(
            iconName: 'share',
            color: AppTheme.primaryBlue,
            size: 4.w,
          ),
          label: Text(
            'Share Your Achievement',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              color: AppTheme.primaryBlue,
              fontWeight: FontWeight.w500,
            ),
          ),
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.primaryBlue,
            backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
