import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class StreakBadge extends StatelessWidget {
  final int streakCount;

  const StreakBadge({super.key, required this.streakCount});

  @override
  Widget build(BuildContext context) {
    final isActive = streakCount > 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.warning.withOpacity(0.15)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? AppColors.warning : AppColors.border,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            color: isActive ? const Color(0xFFFF9600) : AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 6),
          Text(
            '$streakCount',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: isActive ? const Color(0xFFFF9600) : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}