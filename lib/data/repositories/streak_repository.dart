import 'package:isar/isar.dart';
import '../local/isar_service.dart';
import '../models/streak_model.dart';

class StreakRepository {
  Future<Isar> get _db async => IsarService.instance.db;

  Future<StreakModel> getOrCreate(int userId) async {
    final db = await _db;
    final existing =
    await db.streakModels.filter().userIdEqualTo(userId).findFirst();

    if (existing != null) return existing;

    final fresh = StreakModel()..userId = userId;
    await db.writeTxn(() async {
      await db.streakModels.put(fresh);
    });
    return fresh;
  }

  /// Se llama cada vez que el usuario completa una actividad válida
  /// (ej. terminar una partida del Memorama). Idempotente por día:
  /// si ya se registró actividad hoy, no vuelve a sumar.
  Future<StreakModel> registerActivityToday(int userId) async {
    final db = await _db;
    final streak = await getOrCreate(userId);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final status = streak.evaluateStatus();

    switch (status) {
      case StreakStatus.completedToday:
      // Ya contaba hoy, no hacemos nada
        break;
      case StreakStatus.active:
        streak.currentStreak += 1;
        streak.activityDates = [...streak.activityDates, today];
        break;
      case StreakStatus.broken:
      case StreakStatus.none:
        streak.currentStreak = 1;
        streak.activityDates = [...streak.activityDates, today];
        break;
    }

    if (streak.currentStreak > streak.longestStreak) {
      streak.longestStreak = streak.currentStreak;
    }

    streak.lastActivityDate = today;

    await db.writeTxn(() async {
      await db.streakModels.put(streak);
    });

    return streak;
  }

  /// Devuelve los últimos 7 días como bool (true = hubo actividad),
  /// para pintar el calendario semanal tipo Duolingo.
  Future<List<bool>> getLast7DaysActivity(int userId) async {
    final streak = await getOrCreate(userId);
    final now = DateTime.now();
    final result = <bool>[];

    for (int i = 6; i >= 0; i--) {
      final day = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: i));
      final hasActivity = streak.activityDates.any((d) =>
      d.year == day.year && d.month == day.month && d.day == day.day);
      result.add(hasActivity);
    }

    return result;
  }
}