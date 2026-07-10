import 'package:isar/isar.dart';

part 'user_model.g.dart';

@collection
class UserModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, caseSensitive: false)
  late String username;

  late String passwordHash; // nunca guardamos texto plano

  late String displayName;

  String? profileImagePath; // ruta local del archivo (image_picker)

  late DateTime createdAt;

  DateTime? lastLoginAt;

  // Nivel general del usuario (no del juego), útil para el dashboard
  int totalXp = 0;

  int get level => (totalXp / 100).floor() + 1;
}