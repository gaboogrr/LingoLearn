import 'package:isar/isar.dart';

part 'streak_model.g.dart';

@collection
class StreakModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late int userId; // un registro de racha por usuario

  int currentStreak = 0;

  int longestStreak = 0;

  DateTime? lastActivityDate; // solo se compara por día, no por hora exacta

  // Historial simple para pintar el calendario semanal tipo Duolingo
  List<DateTime> activityDates = [];

  /// Determina si la racha sigue viva, se rompió, o ya se completó hoy
  StreakStatus evaluateStatus() {
    if (lastActivityDate == null) return StreakStatus.none;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = DateTime(
      lastActivityDate!.year,
      lastActivityDate!.month,
      lastActivityDate!.day,
    );

    final diff = today.difference(last).inDays;

    if (diff == 0) return StreakStatus.completedToday;
    if (diff == 1) return StreakStatus.active;
    return StreakStatus.broken;
  }
}

enum StreakStatus { none, active, completedToday, broken }