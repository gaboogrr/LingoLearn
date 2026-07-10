import 'package:isar/isar.dart';
import '../local/isar_service.dart';
import '../models/user_model.dart';
import '../../core/utils/password_hasher.dart';

class UserRepository {
  Future<Isar> get _db async => IsarService.instance.db;

  /// Retorna null si el username ya existe
  Future<UserModel?> register({
    required String username,
    required String password,
    required String displayName,
  }) async {
    final db = await _db;

    final existing = await db.userModels
        .filter()
        .usernameEqualTo(username.trim(), caseSensitive: false)
        .findFirst();

    if (existing != null) return null;

    final newUser = UserModel()
      ..username = username.trim()
      ..passwordHash = PasswordHasher.hash(password)
      ..displayName = displayName.trim()
      ..createdAt = DateTime.now()
      ..lastLoginAt = DateTime.now();

    await db.writeTxn(() async {
      await db.userModels.put(newUser);
    });

    return newUser;
  }

  /// Retorna el usuario si las credenciales son correctas, null si fallan
  Future<UserModel?> login({
    required String username,
    required String password,
  }) async {
    final db = await _db;

    final user = await db.userModels
        .filter()
        .usernameEqualTo(username.trim(), caseSensitive: false)
        .findFirst();

    if (user == null) return null;
    if (!PasswordHasher.verify(password, user.passwordHash)) return null;

    user.lastLoginAt = DateTime.now();
    await db.writeTxn(() async {
      await db.userModels.put(user);
    });

    return user;
  }

  Future<UserModel?> getById(int id) async {
    final db = await _db;
    return db.userModels.get(id);
  }

  Future<void> updateUser(UserModel user) async {
    final db = await _db;
    await db.writeTxn(() async {
      await db.userModels.put(user);
    });
  }

  Future<void> addXp(int userId, int amount) async {
    final db = await _db;
    final user = await db.userModels.get(userId);
    if (user == null) return;

    user.totalXp += amount;
    await db.writeTxn(() async {
      await db.userModels.put(user);
    });
  }
}