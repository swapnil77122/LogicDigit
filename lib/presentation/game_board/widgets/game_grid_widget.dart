import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'dart:math' as math;

import './grid_cell_widget.dart';

class GameGridWidget extends StatelessWidget {
  final List<List<int?>> gridData;
  final List<List<bool>> selectedCells;
  final List<List<bool>> matchedCells;
  final Function(int, int) onCellTap;

  const GameGridWidget({
    super.key,
    required this.gridData,
    required this.selectedCells,
    required this.matchedCells,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate available space and make grid fill entire area
        final availableHeight = constraints.maxHeight;
        final availableWidth = constraints.maxWidth;

        // Calculate cell size to fill the entire available space
        final cellHeight = availableHeight / gridData.length;
        final cellWidth = availableWidth / gridData.first.length;

        // Use the smaller dimension to maintain aspect ratio, but expand to fill screen
        final cellSize = math.min(cellHeight, cellWidth);

        return Container(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(gridData.length, (rowIndex) {
              return Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                      List.generate(gridData[rowIndex].length, (colIndex) {
                    final cellValue = gridData[rowIndex][colIndex];
                    if (cellValue == null) {
                      return Expanded(
                        child: Container(
                          margin: EdgeInsets.all(0.2.w),
                          height: double.infinity,
                        ),
                      );
                    }

                    return Expanded(
                      child: Container(
                        height: double.infinity,
                        margin: EdgeInsets.all(0.2.w),
                        child: GridCellWidget(
                          value: cellValue,
                          isSelected: selectedCells[rowIndex][colIndex],
                          isMatched: matchedCells[rowIndex][colIndex],
                          onTap: () => onCellTap(rowIndex, colIndex),
                          size: cellSize,
                        ),
                      ),
                    );
                  }),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}