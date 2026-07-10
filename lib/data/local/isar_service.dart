import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/user_model.dart';
import '../models/progress_model.dart';
import '../models/streak_model.dart';

class IsarService {
  IsarService._();
  static final IsarService instance = IsarService._();

  Isar? _isar;

  Future<Isar> get db async {
    if (_isar != null) return _isar!;
    _isar = await _openDb();
    return _isar!;
  }

  Future<Isar> _openDb() async {
    final dir = await getApplicationDocumentsDirectory();
    return Isar.open(
      [UserModelSchema, ProgressModelSchema, StreakModelSchema],
      directory: dir.path,
      name: 'linguaquest_db',
    );
  }
}