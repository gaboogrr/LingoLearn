import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppSnackbar {
  AppSnackbar._();

  static final _correctPhrases = [
    '¡Excelente! 🎉',
    '¡Muy bien! 💪',
    '¡Correcto! Sigues así',
    '¡Eso es! 🔥',
    '¡Perfecto!',
  ];

  static final _incorrectPhrases = [
    'Casi lo tienes 🤔',
    'No es esa, ¡inténtalo de nuevo!',
    'Sigue intentando 💡',
    'Esa no era... ¡vas bien igual!',
  ];

  static void showCorrect(BuildContext context, {String? customMessage}) {
    _show(
      context,
      message: customMessage ?? (_correctPhrases..shuffle()).first,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle_rounded,
    );
  }

  static void showIncorrect(BuildContext context, {String? customMessage}) {
    _show(
      context,
      message: customMessage ?? (_incorrectPhrases..shuffle()).first,
      backgroundColor: AppColors.error,
      icon: Icons.cancel_rounded,
    );
  }

  static void showInfo(BuildContext context, String message) {
    _show(
      context,
      message: message,
      backgroundColor: AppColors.secondary,
      icon: Icons.info_rounded,
    );
  }

  static void _show(
      BuildContext context, {
        required String message,
        required Color backgroundColor,
        required IconData icon,
      }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(milliseconds: 1400),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}