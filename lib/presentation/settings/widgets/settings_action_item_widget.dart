import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SettingsActionItemWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isFirst;
  final bool isLast;
  final bool isDestructive;
  final bool showDisclosure;

  const SettingsActionItemWidget({
    Key? key,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.icon,
    this.isFirst = false,
    this.isLast = false,
    this.isDestructive = false,
    this.showDisclosure = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color titleColor =
        isDestructive ? AppTheme.alertRed : AppTheme.textCharcoal;
    final Color iconColor =
        isDestructive ? AppTheme.alertRed : AppTheme.primaryBlue;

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
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomIconWidget(
                  iconName: icon.toString().split('.').last,
                  color: iconColor,
                  size: 20,
                ),
              )
            : null,
        title: Text(
          title,
          style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: titleColor,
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
        trailing: showDisclosure
            ? CustomIconWidget(
                iconName: 'chevron_right',
                color: AppTheme.mutedPurple,
                size: 16,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
