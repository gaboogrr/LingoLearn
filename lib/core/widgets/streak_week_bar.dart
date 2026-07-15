import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_colors.dart';

class StreakWeekBar extends StatelessWidget {
  final List<bool> weekActivity; // 7 valores, hoy es el último
  final int currentStreak;

  const StreakWeekBar({
    super.key,
    required this.weekActivity,
    required this.currentStreak,
  });

  static const _dayLabels = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday; // 1 = lunes

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.local_fire_department_rounded,
                  color: Colors.deepOrange, size: 28),
              const SizedBox(width: 8),
              Text(
                '$currentStreak días de racha',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final active = weekActivity[index];
              // El índice 6 siempre es "hoy" en nuestra lista
              final isToday = index == 6;
              final labelIndex = (today - 1 - (6 - index)) % 7;
              final safeLabelIndex =
              labelIndex < 0 ? labelIndex + 7 : labelIndex;

              return Column(
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: active
                          ? Colors.deepOrange
                          : AppColors.border,
                      shape: BoxShape.circle,
                      border: isToday
                          ? Border.all(color: AppColors.secondary, width: 2)
                          : null,
                    ),
                    child: Icon(
                      active
                          ? Icons.local_fire_department_rounded
                          : Icons.circle_outlined,
                      color: active ? Colors.white : AppColors.textSecondary,
                      size: 18,
                    ),
                  ).animate(target: active ? 1 : 0).scaleXY(
                    begin: 0.8,
                    end: 1,
                    duration: 300.ms,
                    curve: Curves.easeOut,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _dayLabels[safeLabelIndex],
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}