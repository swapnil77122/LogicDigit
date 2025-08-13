import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TutorialNavigationButtons extends StatelessWidget {
  final bool showPrevious;
  final bool showNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final String nextButtonText;

  const TutorialNavigationButtons({
    Key? key,
    required this.showPrevious,
    required this.showNext,
    this.onPrevious,
    this.onNext,
    this.nextButtonText = 'Next',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          showPrevious
              ? OutlinedButton(
                  onPressed: onPrevious,
                  style: OutlinedButton.styleFrom(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
                    side: BorderSide(
                      color: AppTheme.mutedPurple,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'arrow_back_ios',
                        color: AppTheme.mutedPurple,
                        size: 16,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        'Previous',
                        style:
                            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.mutedPurple,
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(width: 20.w),
          showNext
              ? ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: AppTheme.warmWhite,
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
                    elevation: 4,
                    shadowColor: AppTheme.primaryBlue.withValues(alpha: 0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        nextButtonText,
                        style:
                            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.warmWhite,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 1.w),
                      CustomIconWidget(
                        iconName: 'arrow_forward_ios',
                        color: AppTheme.warmWhite,
                        size: 16,
                      ),
                    ],
                  ),
                )
              : SizedBox(width: 20.w),
        ],
      ),
    );
  }
}
