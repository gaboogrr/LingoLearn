import 'package:flutter/foundation.dart';
import '../data/models/progress_model.dart';
import '../data/repositories/progress_repository.dart';

class UserProvider extends ChangeNotifier {
  final ProgressRepository _progressRepository = ProgressRepository();

  Map<GameType, ProgressModel> _progressByGame = {};
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  ProgressModel? progressFor(GameType type) => _progressByGame[type];

  Future<void> loadProgress(int userId) async {
    _isLoading = true;
    notifyListeners();

    final list = await _progressRepository.getAllForUser(userId);
    _progressByGame = {for (final p in list) p.gameType: p};

    // Asegura que exista un registro para cada juego (aunque nunca se haya jugado)
    for (final type in GameType.values) {
      _progressByGame.putIfAbsent(
        type,
            () => ProgressModel()
          ..userId = userId
          ..gameType = type,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshAfterGame(int userId) => loadProgress(userId);
}