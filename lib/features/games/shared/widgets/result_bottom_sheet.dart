import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';

class ResultBottomSheet extends StatefulWidget {
  final int score;
  final int correctAnswers;
  final int wrongAnswers;
  final int xpEarned;
  final bool streakIncreased;
  final int currentStreak;
  final VoidCallback onPlayAgain;
  final VoidCallback onGoToDashboard;

  const ResultBottomSheet({
    super.key,
    required this.score,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.xpEarned,
    required this.streakIncreased,
    required this.currentStreak,
    required this.onPlayAgain,
    required this.onGoToDashboard,
  });

  @override
  State<ResultBottomSheet> createState() => _ResultBottomSheetState();
}

class _ResultBottomSheetState extends State<ResultBottomSheet> {
  late final ConfettiController _confettiController;

  bool get _didWell =>
      widget.correctAnswers >= widget.wrongAnswers && widget.correctAnswers > 0;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    if (_didWell) {
      // Pequeño delay para que coincida con la animación de entrada
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) _confettiController.play();
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _didWell ? Icons.emoji_events_rounded : Icons.sentiment_satisfied_rounded,
                  color: _didWell ? AppColors.warning : AppColors.secondary,
                  size: 64,
                ).animate().scale(
                  duration: 400.ms,
                  curve: Curves.elasticOut,
                ),
                const SizedBox(height: 12),
                Text(
                  _didWell ? '¡Buen trabajo!' : '¡Sigue practicando!',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _StatBox(
                      label: 'Aciertos',
                      value: '${widget.correctAnswers}',
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 10),
                    _StatBox(
                      label: 'Errores',
                      value: '${widget.wrongAnswers}',
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 10),
                    _StatBox(
                      label: 'XP ganado',
                      value: '+${widget.xpEarned}',
                      color: AppColors.secondary,
                    ),
                  ],
                ),
                if (widget.streakIncreased) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.local_fire_department_rounded,
                            color: Color(0xFFFF9600)),
                        const SizedBox(width: 8),
                        Text(
                          '¡Racha de ${widget.currentStreak} días!',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFFF9600),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3, end: 0),
                ],
                const SizedBox(height: 28),
                PrimaryButton(label: 'Jugar de nuevo', onPressed: widget.onPlayAgain),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: widget.onGoToDashboard,
                  child: const Text(
                    'Volver al menú',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_didWell)
          Positioned(
            top: -20,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 24,
              maxBlastForce: 18,
              minBlastForce: 8,
              gravity: 0.3,
              colors: const [
                AppColors.primary,
                AppColors.secondary,
                AppColors.warning,
              ],
            ),
          ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatBox({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w800, fontSize: 17, color: color)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}