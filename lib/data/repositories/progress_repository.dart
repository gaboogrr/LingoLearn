import 'package:isar/isar.dart';
import '../local/isar_service.dart';
import '../models/progress_model.dart';

class ProgressRepository {
  Future<Isar> get _db async => IsarService.instance.db;

  /// Devuelve el progreso de un juego específico, creándolo si no existe
  Future<ProgressModel> getOrCreate(int userId, GameType gameType) async {
    final db = await _db;

    final existing = await db.progressModels
        .filter()
        .userIdEqualTo(userId)
        .gameTypeEqualTo(gameType)
        .findFirst();

    if (existing != null) return existing;

    final fresh = ProgressModel()
      ..userId = userId
      ..gameType = gameType;

    await db.writeTxn(() async {
      await db.progressModels.put(fresh);
    });

    return fresh;
  }

  Future<List<ProgressModel>> getAllForUser(int userId) async {
    final db = await _db;
    return db.progressModels.filter().userIdEqualTo(userId).findAll();
  }

  /// Registra el resultado de una sesión de juego (usado en FASE 5)
  Future<void> recordSession({
    required int userId,
    required GameType gameType,
    required int correctAnswers,
    required int wrongAnswers,
    required int score,
  }) async {
    final db = await _db;
    final progress = await getOrCreate(userId, gameType);

    progress.timesPlayed += 1;
    progress.totalCorrectAnswers += correctAnswers;
    progress.totalWrongAnswers += wrongAnswers;
    if (score > progress.bestScore) progress.bestScore = score;
    progress.lastPlayedAt = DateTime.now();

    final total = correctAnswers + wrongAnswers;
    if (total > 0) {
      progress.completionRate = (correctAnswers / total).clamp(0.0, 1.0);
    }

    await db.writeTxn(() async {
      await db.progressModels.put(progress);
    });
  }
}