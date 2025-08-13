import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class TutorialDemoGrid extends StatefulWidget {
  final int currentStage;
  final Function(int, int) onCellTap;
  final List<List<int?>> gridData;
  final List<List<bool>> selectedCells;
  final List<List<bool>> matchedCells;
  final bool showInvalidFeedback;

  const TutorialDemoGrid({
    Key? key,
    required this.currentStage,
    required this.onCellTap,
    required this.gridData,
    required this.selectedCells,
    required this.matchedCells,
    required this.showInvalidFeedback,
  }) : super(key: key);

  @override
  State<TutorialDemoGrid> createState() => _TutorialDemoGridState();
}

class _TutorialDemoGridState extends State<TutorialDemoGrid>
    with TickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _shakeController,
      curve: Curves.elasticIn,
    ));
  }

  @override
  void didUpdateWidget(TutorialDemoGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showInvalidFeedback && !oldWidget.showInvalidFeedback) {
      _shakeController.forward().then((_) {
        _shakeController.reverse();
      });
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: widget.showInvalidFeedback
              ? Offset(_shakeAnimation.value, 0)
              : Offset.zero,
          child: Container(
            width: 80.w,
            height: 80.w,
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.shadowLight,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                final row = index ~/ 3;
                final col = index % 3;
                final cellValue = widget.gridData[row][col];
                final isSelected = widget.selectedCells[row][col];
                final isMatched = widget.matchedCells[row][col];

                return GestureDetector(
                  onTap: cellValue != null
                      ? () => widget.onCellTap(row, col)
                      : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: _getCellColor(cellValue, isSelected, isMatched),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? AppTheme.primaryBlue
                            : AppTheme.subtleSilver,
                        width: isSelected ? 3 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color:
                                    AppTheme.primaryBlue.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: cellValue != null
                          ? Text(
                              cellValue.toString(),
                              style: AppTheme.lightTheme.textTheme.titleLarge
                                  ?.copyWith(
                                color: isMatched
                                    ? AppTheme.textCharcoal
                                        .withValues(alpha: 0.5)
                                    : AppTheme.textCharcoal,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Color _getCellColor(int? cellValue, bool isSelected, bool isMatched) {
    if (widget.showInvalidFeedback && isSelected) {
      return AppTheme.alertRed.withValues(alpha: 0.3);
    }

    if (isMatched) {
      return AppTheme.successGreen.withValues(alpha: 0.2);
    }

    if (isSelected) {
      return AppTheme.primaryBlue.withValues(alpha: 0.1);
    }

    if (cellValue != null) {
      return AppTheme.lightTheme.colorScheme.surface;
    }

    return AppTheme.neutralGray;
  }
}
