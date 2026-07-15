import 'package:flutter/foundation.dart';
import '../data/models/streak_model.dart';
import '../data/repositories/streak_repository.dart';

class StreakProvider extends ChangeNotifier {
  final StreakRepository _repository = StreakRepository();

  StreakModel? _streak;
  List<bool> _weekActivity = List.filled(7, false);
  bool _isLoading = false;

  StreakModel? get streak => _streak;
  List<bool> get weekActivity => _weekActivity;
  bool get isLoading => _isLoading;
  int get currentStreak => _streak?.currentStreak ?? 0;
  StreakStatus get status => _streak?.evaluateStatus() ?? StreakStatus.none;

  Future<void> load(int userId) async {
    _isLoading = true;
    notifyListeners();

    _streak = await _repository.getOrCreate(userId);
    _weekActivity = await _repository.getLast7DaysActivity(userId);

    _isLoading = false;
    notifyListeners();
  }

  /// Retorna true si la racha subió (para disparar confetti/animación)
  Future<bool> registerActivity(int userId) async {
    final before = _streak?.currentStreak ?? 0;
    _streak = await _repository.registerActivityToday(userId);
    _weekActivity = await _repository.getLast7DaysActivity(userId);
    notifyListeners();
    return _streak!.currentStreak > before;
  }
}