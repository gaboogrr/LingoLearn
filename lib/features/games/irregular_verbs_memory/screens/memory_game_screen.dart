import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/game_completion_handler.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../data/models/progress_model.dart';
import '../../shared/widgets/feedback_animation.dart';
import '../logic/memory_game_controller.dart';
import '../widgets/memory_card_widget.dart';

class MemoryGameScreen extends StatelessWidget {
  const MemoryGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MemoryGameController()..startNewGame(),
      child: const _MemoryGameView(),
    );
  }
}

class _MemoryGameView extends StatelessWidget {
  const _MemoryGameView();

  Future<void> _handleCardTap(BuildContext context, String cardId) async {
    final controller = context.read<MemoryGameController>();
    final result = await controller.onCardTapped(cardId);

    if (!context.mounted || result == RoundResult.none) return;

    final isCorrect = result == RoundResult.match;
    FeedbackOverlay.show(context, isCorrect: isCorrect);
    isCorrect
        ? AppSnackbar.showCorrect(context)
        : AppSnackbar.showIncorrect(context);

    if (controller.isGameCompleted) {
      // Pequeña pausa para que se vea la última carta emparejada antes del resumen
      await Future.delayed(const Duration(milliseconds: 500));
      if (!context.mounted) return;
      _finishGame(context, controller);
    }
  }

  void _finishGame(BuildContext context, MemoryGameController controller) {
    GameCompletionHandler.completeGame(
      context: context,
      gameType: GameType.irregularVerbsMemory,
      score: controller.score,
      correctAnswers: controller.matches,
      wrongAnswers: controller.mistakes,
      onPlayAgain: () {
        Navigator.of(context).pop(); // cierra el bottom sheet
        controller.startNewGame();
      },
      onGoToDashboard: () {
        Navigator.of(context).popUntil((route) => route.isFirst);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MemoryGameController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Verbos Irregulares'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _ScoreHeader(
                matches: controller.matches,
                mistakes: controller.mistakes,
                totalPairs: controller.totalPairs,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.cards.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4, // pensado para tablet en horizontal
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (context, index) {
                    final card = controller.cards[index];
                    return MemoryCardWidget(
                      card: card,
                      onTap: () => _handleCardTap(context, card.id),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScoreHeader extends StatelessWidget {
  final int matches;
  final int mistakes;
  final int totalPairs;

  const _ScoreHeader({
    required this.matches,
    required this.mistakes,
    required this.totalPairs,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _MiniStat(
            icon: Icons.check_circle_rounded,
            color: AppColors.success,
            label: 'Pares',
            value: '$matches/$totalPairs',
          ),
          _MiniStat(
            icon: Icons.cancel_rounded,
            color: AppColors.error,
            label: 'Errores',
            value: '$mistakes',
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 100,
              child: LinearProgressIndicator(
                value: totalPairs == 0 ? 0 : matches / totalPairs,
                minHeight: 8,
                backgroundColor: AppColors.border,
                valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _MiniStat({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            Text(label,
                style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}