import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../logic/word_search_controller.dart';

class WordBankPanel extends StatelessWidget {
  const WordBankPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<WordSearchController>();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: controller.words.map((w) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: w.isFound
                ? AppColors.success.withOpacity(0.15)
                : AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            w.word,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              decoration: w.isFound ? TextDecoration.lineThrough : null,
              color: w.isFound ? AppColors.textSecondary : AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),
    );
  }
}