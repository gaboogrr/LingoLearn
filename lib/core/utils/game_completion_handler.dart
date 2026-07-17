import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/progress_model.dart';
import '../../data/repositories/progress_repository.dart';
import '../../data/repositories/user_repository.dart';
import '../../providers/auth_provider.dart';
import '../../providers/streak_provider.dart';
import '../../providers/user_provider.dart';
import '../../features/games/shared/widgets/result_bottom_sheet.dart';


class GameCompletionHandler {
  GameCompletionHandler._();

  static final _progressRepository = ProgressRepository();
  static final _userRepository = UserRepository();

  /// Se llama UNA vez al terminar una partida completa (no por cada jugada).
  /// Guarda estadísticas, suma XP, evalúa la racha diaria y muestra el resumen.
  static Future<void> completeGame({
    required BuildContext context,
    required GameType gameType,
    required int score,
    required int correctAnswers,
    required int wrongAnswers,
    required VoidCallback onPlayAgain,
    required VoidCallback onGoToDashboard,
    int xpPerCorrect = 10,
  }) async {
    try {
      final auth = context.read<AuthProvider>();
      final user = auth.currentUser;
      if (user == null) {
        debugPrint('⚠️ GameCompletionHandler: currentUser es null, abortando.');
        return;
      }

      // 1. Guardar progreso del juego
      await _progressRepository.registerGameResult(
        userId: user.id,
        gameType: gameType,
        score: score,
        correctAnswers: correctAnswers,
        wrongAnswers: wrongAnswers,
      );

      if (!context.mounted) return;
      await context.read<UserProvider>().refreshAfterGame(user.id);

      bool streakIncreased = false;
      if (correctAnswers > 0) {
        if (!context.mounted) return;
        streakIncreased =
        await context.read<StreakProvider>().registerActivity(user.id);
      }

      final xpEarned = correctAnswers * xpPerCorrect;
      if (xpEarned > 0) {
        await _userRepository.addXp(user.id, xpEarned);
        final refreshedUser = await _userRepository.getById(user.id);
        if (refreshedUser != null && context.mounted) {
          auth.updateCurrentUser(refreshedUser);
        }
      }

      if (!context.mounted) return;

      final currentStreak = context.read<StreakProvider>().currentStreak;

      showModalBottomSheet(
        context: context,
        isDismissible: false,
        enableDrag: false,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => ResultBottomSheet(
          score: score,
          correctAnswers: correctAnswers,
          wrongAnswers: wrongAnswers,
          xpEarned: xpEarned,
          streakIncreased: streakIncreased,
          currentStreak: currentStreak,
          onPlayAgain: onPlayAgain,
          onGoToDashboard: onGoToDashboard,
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('❌ Error en GameCompletionHandler.completeGame: $e');
      debugPrint('$stackTrace');
    }
  }
  }
