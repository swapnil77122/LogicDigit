import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SettingsStatusItemWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String status;
  final bool isOnline;
  final IconData? icon;
  final bool isFirst;
  final bool isLast;

  const SettingsStatusItemWidget({
    Key? key,
    required this.title,
    this.subtitle,
    required this.status,
    required this.isOnline,
    this.icon,
    this.isFirst = false,
    this.isLast = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: !isLast
            ? Border(
                bottom: BorderSide(
                  color: AppTheme.subtleSilver.withValues(alpha: 0.3),
                  width: 0.5,
                ),
              )
            : null,
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        leading: icon != null
            ? Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomIconWidget(
                  iconName: icon.toString().split('.').last,
                  color: AppTheme.primaryBlue,
                  size: 20,
                ),
              )
            : null,
        title: Text(
          title,
          style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.mutedPurple,
                ),
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 2.w,
              height: 2.w,
              decoration: BoxDecoration(
                color: isOnline ? AppTheme.successGreen : AppTheme.mutedPurple,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              status,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: isOnline ? AppTheme.successGreen : AppTheme.mutedPurple,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
