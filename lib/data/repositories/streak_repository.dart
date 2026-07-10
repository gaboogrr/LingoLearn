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
}