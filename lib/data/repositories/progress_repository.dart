import 'package:isar/isar.dart';
import '../local/isar_service.dart';
import '../models/progress_model.dart';

class ProgressRepository {
  Future<Isar> get _db async => IsarService.instance.db;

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

  /// Registra el resultado de una partida y actualiza estadísticas acumuladas
  Future<ProgressModel> registerGameResult({
    required int userId,
    required GameType gameType,
    required int score,
    required int correctAnswers,
    required int wrongAnswers,
  }) async {
    final db = await _db;
    final progress = await getOrCreate(userId, gameType);

    progress.timesPlayed += 1;
    progress.totalCorrectAnswers += correctAnswers;
    progress.totalWrongAnswers += wrongAnswers;
    progress.lastPlayedAt = DateTime.now();
    if (score > progress.bestScore) progress.bestScore = score;

    final totalAnswers = progress.totalCorrectAnswers + progress.totalWrongAnswers;
    progress.completionRate = totalAnswers == 0
        ? 0.0
        : (progress.totalCorrectAnswers / totalAnswers).clamp(0.0, 1.0);

    await db.writeTxn(() async {
      await db.progressModels.put(progress);
    });

    return progress;
  }
}