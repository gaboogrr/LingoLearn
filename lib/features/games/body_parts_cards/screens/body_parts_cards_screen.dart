import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../../core/audio/sound_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../data/models/progress_model.dart';
import '../../../../data/repositories/progress_repository.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/streak_provider.dart';
import '../../../../providers/user_provider.dart';
import '../data/body_parts_data.dart';
import '../widgets/flip_card_widget.dart';

class BodyPartsCardsScreen extends StatefulWidget {
  const BodyPartsCardsScreen({super.key});

  @override
  State<BodyPartsCardsScreen> createState() => _BodyPartsCardsScreenState();
}

class _BodyPartsCardsScreenState extends State<BodyPartsCardsScreen> {
  final _pageController = PageController(viewportFraction: 0.86);
  final _cards = BodyPartsData.cards;
  final _progressRepo = ProgressRepository();

  int _currentIndex = 0;
  final Set<int> _flippedIndexes = {};
  bool _isFinishing = false;

  bool get _isCurrentFlipped => _flippedIndexes.contains(_currentIndex);
  bool get _isLastCard => _currentIndex == _cards.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleFlip(int index) {
    setState(() {
      if (_flippedIndexes.contains(index)) {
        _flippedIndexes.remove(index);
      } else {
        _flippedIndexes.add(index);
      }
    });
  }

  Future<void> _goNext() async {
    if (_isLastCard) {
      await _completeDeck();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _completeDeck() async {
    if (_isFinishing) return;
    setState(() => _isFinishing = true);

    final userId = context.read<AuthProvider>().currentUser?.id;
    bool streakIncremented = false;
    int currentStreak = 0;

    if (userId != null) {
      // 1. Persistimos el progreso de este juego (tarjetas revisadas)
      await _progressRepo.registerGameResult(
        userId: userId,
        gameType: GameType.bodyPartsCards,
        correctAnswers: _flippedIndexes.length,
        wrongAnswers: 0,
        score: _flippedIndexes.length,
      );

      // 2. Registramos la racha del día vía el provider
      if (!mounted) return;
      final streakProvider = context.read<StreakProvider>();
      streakIncremented = await streakProvider.registerActivity(userId);
      currentStreak = streakProvider.currentStreak;

      // 3. Refrescamos el progreso en memoria para que el Dashboard
      //    lea el nuevo completionRate al volver.
      if (!mounted) return;
      await context.read<UserProvider>().refreshAfterGame(userId);
    }

    if (!mounted) return;
    setState(() => _isFinishing = false);

    SoundService().playVictory(); // 🔊 completó el repaso de tarjetas

    _showCompletionDialog(
      streakIncremented: streakIncremented,
      currentStreak: currentStreak,
    );
  }

  void _showCompletionDialog({
    required bool streakIncremented,
    required int currentStreak,
  }) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(streakIncremented ? '🔥' : '🎉',
                  style: const TextStyle(fontSize: 56))
                  .animate()
                  .scale(duration: 400.ms, curve: Curves.easeOutBack),
              const SizedBox(height: 16),
              const Text(
                '¡Repasaste todas\nlas tarjetas!',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
              ),
              const SizedBox(height: 8),
              if (streakIncremented) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4DE),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '¡Racha de $currentStreak días! 🔥',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFB88400),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              const Text(
                'Sigue practicando para reforzar tu vocabulario.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Volver al inicio',
                onPressed: () {
                  Navigator.of(ctx).pop();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Partes del Cuerpo',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _ProgressBar(
              total: _cards.length,
              current: _currentIndex,
              flippedIndexes: _flippedIndexes,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tarjeta ${_currentIndex + 1} de ${_cards.length}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _cards.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double scale = 1.0;
                      if (_pageController.position.haveDimensions) {
                        final page = _pageController.page ?? 0;
                        scale = (1 - ((page - index).abs() * 0.12))
                            .clamp(0.85, 1.0);
                      }
                      return Center(
                        child: Transform.scale(scale: scale, child: child),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 16),
                      child: AspectRatio(
                        aspectRatio: 0.75,
                        child: FlipCardWidget(
                          card: _cards[index],
                          isFlipped: _flippedIndexes.contains(index),
                          onTap: () => _toggleFlip(index),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Row(
                children: [
                  if (_currentIndex > 0)
                    IconButton(
                      onPressed: () => _pageController.previousPage(
                        duration: const Duration(milliseconds: 380),
                        curve: Curves.easeOutCubic,
                      ),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.surface,
                        padding: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  if (_currentIndex > 0) const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label: _isLastCard ? 'Terminar' : 'Siguiente',
                      isLoading: _isFinishing,
                      onPressed: _isCurrentFlipped ? _goNext : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final int total;
  final int current;
  final Set<int> flippedIndexes;

  const _ProgressBar({
    required this.total,
    required this.current,
    required this.flippedIndexes,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: List.generate(total, (index) {
          final isPast = index < current;
          final isCurrent = index == current;
          final isReviewed = flippedIndexes.contains(index);

          Color color;
          if (isReviewed || isPast) {
            color = AppColors.primary;
          } else if (isCurrent) {
            color = AppColors.secondary;
          } else {
            color = AppColors.border;
          }

          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              height: 6,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }),
      ),
    );
  }
}