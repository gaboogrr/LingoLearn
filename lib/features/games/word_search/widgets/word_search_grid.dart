import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../shared/widgets/feedback_animation.dart';
import '../logic/word_search_controller.dart';
import '../logic/word_search_generator.dart';
import '../models/word_search_models.dart';

class WordSearchGrid extends StatelessWidget {
  const WordSearchGrid({super.key});

  void _handleSelectionEnd(BuildContext context, WordSearchController controller) {
    final result = controller.onSelectionEnd();
    if (result == SelectionResult.none) return;

    final isCorrect = result == SelectionResult.correct;
    FeedbackOverlay.show(context, isCorrect: isCorrect);
    isCorrect
        ? AppSnackbar.showCorrect(context)
        : AppSnackbar.showIncorrect(context);
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<WordSearchController>();
    const size = WordSearchGenerator.gridSize;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellSize = constraints.maxWidth / size;

        GridCell cellFromOffset(Offset local) {
          final col = (local.dx / cellSize).floor().clamp(0, size - 1);
          final row = (local.dy / cellSize).floor().clamp(0, size - 1);
          return GridCell(row, col);
        }

        return GestureDetector(
          onPanStart: (d) =>
              controller.onCellTouched(cellFromOffset(d.localPosition)),
          onPanUpdate: (d) =>
              controller.onCellTouched(cellFromOffset(d.localPosition)),
          onPanEnd: (_) => _handleSelectionEnd(context, controller),
          child: SizedBox(
            width: constraints.maxWidth,
            height: cellSize * size,
            child: Stack(
              children: [
                for (int r = 0; r < size; r++)
                  for (int c = 0; c < size; c++)
                    Positioned(
                      left: c * cellSize,
                      top: r * cellSize,
                      width: cellSize,
                      height: cellSize,
                      child: _Cell(
                        letter: controller.grid[r][c],
                        cell: GridCell(r, c),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  final String letter;
  final GridCell cell;

  const _Cell({required this.letter, required this.cell});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<WordSearchController>();

    final isFound = controller.words.any(
          (w) => w.isFound && w.cells.contains(cell),
    );
    final isSelected = controller.selection.contains(cell);

    Color bg = Colors.transparent;
    Color textColor = AppColors.textPrimary;
    if (isFound) {
      bg = AppColors.success.withOpacity(0.35);
      textColor = AppColors.primaryDark;
    } else if (isSelected) {
      bg = AppColors.secondary.withOpacity(0.35);
    }

    return Container(
      margin: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}