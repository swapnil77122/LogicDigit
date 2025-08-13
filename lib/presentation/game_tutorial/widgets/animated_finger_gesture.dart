import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AnimatedFingerGesture extends StatefulWidget {
  final Offset startPosition;
  final Offset endPosition;
  final bool isVisible;
  final Duration animationDuration;

  const AnimatedFingerGesture({
    Key? key,
    required this.startPosition,
    required this.endPosition,
    required this.isVisible,
    this.animationDuration = const Duration(milliseconds: 1500),
  }) : super(key: key);

  @override
  State<AnimatedFingerGesture> createState() => _AnimatedFingerGestureState();
}

class _AnimatedFingerGestureState extends State<AnimatedFingerGesture>
    with TickerProviderStateMixin {
  late AnimationController _positionController;
  late AnimationController _scaleController;
  late Animation<Offset> _positionAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _positionController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _positionAnimation = Tween<Offset>(
      begin: widget.startPosition,
      end: widget.endPosition,
    ).animate(CurvedAnimation(
      parent: _positionController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    if (widget.isVisible) {
      _startAnimation();
    }
  }

  @override
  void didUpdateWidget(AnimatedFingerGesture oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isVisible != oldWidget.isVisible) {
      if (widget.isVisible) {
        _startAnimation();
      } else {
        _stopAnimation();
      }
    }

    if (widget.startPosition != oldWidget.startPosition ||
        widget.endPosition != oldWidget.endPosition) {
      _positionAnimation = Tween<Offset>(
        begin: widget.startPosition,
        end: widget.endPosition,
      ).animate(CurvedAnimation(
        parent: _positionController,
        curve: Curves.easeInOut,
      ));

      if (widget.isVisible) {
        _startAnimation();
      }
    }
  }

  void _startAnimation() {
    _positionController.reset();
    _positionController.repeat(reverse: true);

    // Scale animation for tap effect
    Future.delayed(widget.animationDuration ~/ 2, () {
      if (mounted && widget.isVisible) {
        _scaleController.forward().then((_) {
          if (mounted) {
            _scaleController.reverse();
          }
        });
      }
    });
  }

  void _stopAnimation() {
    _positionController.stop();
    _scaleController.stop();
  }

  @override
  void dispose() {
    _positionController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isVisible) {
      return const SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: Listenable.merge([_positionController, _scaleController]),
      builder: (context, child) {
        return Positioned(
          left: _positionAnimation.value.dx,
          top: _positionAnimation.value.dy,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppTheme.accentOrange.withValues(alpha: 0.8),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentOrange.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'touch_app',
                  color: AppTheme.warmWhite,
                  size: 6.w,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
