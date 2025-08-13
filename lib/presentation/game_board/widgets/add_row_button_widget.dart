import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AddRowButtonWidget extends StatelessWidget {
  final VoidCallback onAddRow;
  final bool isEnabled;

  const AddRowButtonWidget({
    super.key,
    required this.onAddRow,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: ElevatedButton(
        onPressed: isEnabled ? onAddRow : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isEnabled ? AppTheme.primaryBlue : AppTheme.subtleSilver,
          foregroundColor: AppTheme.warmWhite,
          padding: EdgeInsets.symmetric(vertical: 1.5.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          elevation: isEnabled ? 4.0 : 0.0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'add',
              color: isEnabled
                  ? AppTheme.warmWhite
                  : AppTheme.textCharcoal.withValues(alpha: 0.5),
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              'Add Row',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: isEnabled
                    ? AppTheme.warmWhite
                    : AppTheme.textCharcoal.withValues(alpha: 0.5),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
