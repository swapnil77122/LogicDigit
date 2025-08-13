import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TutorialProgressDots extends StatelessWidget {
  final int currentStage;
  final int totalStages;

  const TutorialProgressDots({
    Key? key,
    required this.currentStage,
    required this.totalStages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalStages, (index) {
        final isActive = index <= currentStage;
        final isCurrent = index == currentStage;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          width: isCurrent ? 4.w : 2.w,
          height: 2.w,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primaryBlue : AppTheme.subtleSilver,
            borderRadius: BorderRadius.circular(1.w),
            boxShadow: isCurrent
                ? [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.4),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}
