import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class PerformanceSummaryWidget extends StatefulWidget {
  final Duration completionTime;
  final int totalMoves;
  final int score;
  final int hintsUsed;

  const PerformanceSummaryWidget({
    Key? key,
    required this.completionTime,
    required this.totalMoves,
    required this.score,
    required this.hintsUsed,
  }) : super(key: key);

  @override
  State<PerformanceSummaryWidget> createState() =>
      _PerformanceSummaryWidgetState();
}

class _PerformanceSummaryWidgetState extends State<PerformanceSummaryWidget>
    with TickerProviderStateMixin {
  late AnimationController _countController;
  late Animation<int> _scoreAnimation;
  late Animation<int> _movesAnimation;
  late Animation<int> _hintsAnimation;

  @override
  void initState() {
    super.initState();

    _countController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scoreAnimation = IntTween(
      begin: 0,
      end: widget.score,
    ).animate(CurvedAnimation(
      parent: _countController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _movesAnimation = IntTween(
      begin: 0,
      end: widget.totalMoves,
    ).animate(CurvedAnimation(
      parent: _countController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
    ));

    _hintsAnimation = IntTween(
      begin: 0,
      end: widget.hintsUsed,
    ).animate(CurvedAnimation(
      parent: _countController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    ));

    _countController.forward();
  }

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  String _formatTime(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.warmWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Performance Summary',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textCharcoal,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: 'timer',
                  label: 'Time',
                  value: _formatTime(widget.completionTime),
                  color: AppTheme.primaryBlue,
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _scoreAnimation,
                  builder: (context, child) {
                    return _buildStatItem(
                      icon: 'emoji_events',
                      label: 'Score',
                      value: _scoreAnimation.value.toString(),
                      color: AppTheme.accentOrange,
                    );
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: AnimatedBuilder(
                  animation: _movesAnimation,
                  builder: (context, child) {
                    return _buildStatItem(
                      icon: 'touch_app',
                      label: 'Moves',
                      value: _movesAnimation.value.toString(),
                      color: AppTheme.successGreen,
                    );
                  },
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _hintsAnimation,
                  builder: (context, child) {
                    return _buildStatItem(
                      icon: 'lightbulb',
                      label: 'Hints',
                      value: _hintsAnimation.value.toString(),
                      color: AppTheme.mutedPurple,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(3.w),
      margin: EdgeInsets.symmetric(horizontal: 1.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          CustomIconWidget(
            iconName: icon,
            color: color,
            size: 6.w,
          ),
          SizedBox(height: 1.h),
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textCharcoal,
            ),
          ),
        ],
      ),
    );
  }
}
