import 'package:isar/isar.dart';

part 'progress_model.g.dart';

enum GameType {
  bodyPartsCards,
  irregularVerbsMemory,
  wordSearch,
}

@collection
class ProgressModel {
  Id id = Isar.autoIncrement;

  @Index()
  late int userId; // relación manual con UserModel.id

  @Enumerated(EnumType.name)
  late GameType gameType;

  int timesPlayed = 0;

  int bestScore = 0;

  int totalCorrectAnswers = 0;

  int totalWrongAnswers = 0;

  DateTime? lastPlayedAt;

  // Progreso 0.0 - 1.0 para barras de progreso en el dashboard
  double completionRate = 0.0;
}