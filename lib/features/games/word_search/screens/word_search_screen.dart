import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/game_completion_handler.dart';
import '../../../../data/models/progress_model.dart';
import '../logic/word_search_controller.dart';
import '../widgets/word_search_grid.dart';
import '../widgets/word_bank_panel.dart';

class WordSearchScreen extends StatelessWidget {
  const WordSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WordSearchController()..startNewGame(),
      child: const _WordSearchView(),
    );
  }
}

class _WordSearchView extends StatefulWidget {
  const _WordSearchView();

  @override
  State<_WordSearchView> createState() => _WordSearchViewState();
}

class _WordSearchViewState extends State<_WordSearchView> {
  bool _completedHandled = false;

  void _tryFinish(WordSearchController controller) {
    if (controller.isGameCompleted && !_completedHandled) {
      _completedHandled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        GameCompletionHandler.completeGame(
          context: context,
          gameType: GameType.wordSearch,
          score: controller.score,
          correctAnswers: controller.foundCount,
          wrongAnswers: controller.wrongAttempts,
          onPlayAgain: () {
            Navigator.of(context).pop();
            setState(() => _completedHandled = false);
            controller.startNewGame();
          },
          onGoToDashboard: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<WordSearchController>();
    _tryFinish(controller);

    final minutes = (controller.secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (controller.secondsRemaining % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Sopa de Letras'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${controller.foundCount}/${controller.totalWords} palabras',
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                    Row(
                      children: [
                        const Icon(Icons.timer_rounded, color: AppColors.warning, size: 20),
                        const SizedBox(width: 6),
                        Text('$minutes:$seconds',
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const WordSearchGrid(),
              const SizedBox(height: 16),
              const WordBankPanel(),
            ],
          ),
        ),
      ),
    );
  }
}