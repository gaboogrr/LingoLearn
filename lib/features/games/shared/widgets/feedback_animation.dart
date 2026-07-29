import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';

/// Overlay flotante que aparece brevemente en el centro de la pantalla
/// para reforzar visualmente un acierto o un fallo.
class FeedbackOverlay {
  FeedbackOverlay._();

  static void show(BuildContext context, {required bool isCorrect}) {
    final overlayState = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (ctx) => Positioned(
        top: MediaQuery.of(ctx).size.height * 0.32,
        left: 0,
        right: 0,
        child: IgnorePointer(
          child: Center(
            child: _FeedbackIcon(isCorrect: isCorrect),
          ),
        ),
      ),
    );

    overlayState.insert(entry);
    Future.delayed(const Duration(milliseconds: 850), () {
      entry.remove();
    });
  }
}

class _FeedbackIcon extends StatelessWidget {
  final bool isCorrect;

  const _FeedbackIcon({required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? AppColors.success : AppColors.error;
    final icon = isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 20,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 48),
    )
        .animate()
        .scale(
      begin: const Offset(0.4, 0.4),
      end: const Offset(1, 1),
      duration: 250.ms,
      curve: Curves.elasticOut,
    )
        .then(delay: 350.ms)
        .fadeOut(duration: 250.ms)
        .scale(begin: const Offset(1, 1), end: const Offset(0.8, 0.8));
  }
}