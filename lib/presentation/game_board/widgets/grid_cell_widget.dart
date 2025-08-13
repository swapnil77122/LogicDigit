import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../theme/app_theme.dart';

class GridCellWidget extends StatefulWidget {
  final int value;
  final bool isSelected;
  final bool isMatched;
  final VoidCallback onTap;
  final double size;

  const GridCellWidget({
    super.key,
    required this.value,
    required this.isSelected,
    required this.isMatched,
    required this.onTap,
    required this.size,
  });

  @override
  State<GridCellWidget> createState() => _GridCellWidgetState();
}

class _GridCellWidgetState extends State<GridCellWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(GridCellWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isSelected && !oldWidget.isSelected) {
      _animationController.forward();
    } else if (!widget.isSelected && oldWidget.isSelected) {
      _animationController.reverse();
    }
  }

  Color get _cellColor {
    if (widget.isMatched) {
      return AppTheme.successGreen.withValues(alpha: 0.3);
    } else if (widget.isSelected) {
      return AppTheme.primaryBlue.withValues(alpha: 0.4);
    } else {
      return Colors.grey[100]!;
    }
  }

  Color get _borderColor {
    if (widget.isMatched) {
      return AppTheme.successGreen;
    } else if (widget.isSelected) {
      return AppTheme.primaryBlue;
    } else {
      return Colors.grey.withValues(alpha: 0.3);
    }
  }

  Color get _textColor {
    if (widget.isMatched) {
      return AppTheme.successGreen;
    } else if (widget.isSelected) {
      return AppTheme.primaryBlue;
    } else {
      return Colors.black87;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: GestureDetector(
              onTap: widget.onTap,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: _cellColor,
                  border: Border.all(
                    color: _borderColor,
                    width: widget.isSelected ? 3.0 : 2.0,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: widget.isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                            blurRadius: 8.0,
                            spreadRadius: 2.0,
                            offset: const Offset(0, 4),
                          )
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4.0,
                            spreadRadius: 1.0,
                            offset: const Offset(0, 2),
                          )
                        ],
                ),
                child: Center(
                  child: Text(
                    widget.value.toString(),
                    style:
                        AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                      color: _textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: widget.size > 8.h ? 24.sp : 20.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}