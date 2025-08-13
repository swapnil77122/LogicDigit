import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class AchievementStarsWidget extends StatefulWidget {
  final int starsEarned;
  final int maxStars;

  const AchievementStarsWidget({
    Key? key,
    required this.starsEarned,
    this.maxStars = 3,
  }) : super(key: key);

  @override
  State<AchievementStarsWidget> createState() => _AchievementStarsWidgetState();
}

class _AchievementStarsWidgetState extends State<AchievementStarsWidget>
    with TickerProviderStateMixin {
  late List<AnimationController> _starControllers;
  late List<Animation<double>> _starAnimations;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startStarAnimations();
  }

  void _initializeAnimations() {
    _starControllers = List.generate(
      widget.maxStars,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );

    _starAnimations = _starControllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.elasticOut,
        ),
      );
    }).toList();
  }

  void _startStarAnimations() {
    for (int i = 0; i < widget.starsEarned; i++) {
      Future.delayed(Duration(milliseconds: i * 200), () {
        if (mounted) {
          _starControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _starControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.maxStars, (index) {
          final isEarned = index < widget.starsEarned;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.w),
            child: AnimatedBuilder(
              animation: _starAnimations[index],
              builder: (context, child) {
                return Transform.scale(
                  scale: isEarned ? _starAnimations[index].value : 1.0,
                  child: Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isEarned
                          ? RadialGradient(
                              colors: [
                                AppTheme.accentOrange,
                                AppTheme.accentOrange.withValues(alpha: 0.8),
                              ],
                            )
                          : null,
                      color: isEarned ? null : AppTheme.subtleSilver,
                      boxShadow: isEarned
                          ? [
                              BoxShadow(
                                color: AppTheme.accentOrange
                                    .withValues(alpha: 0.4),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ]
                          : null,
                    ),
                    child: CustomIconWidget(
                      iconName: 'star',
                      color:
                          isEarned ? AppTheme.warmWhite : AppTheme.mutedPurple,
                      size: 6.w,
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
