import 'dart:convert';
import 'package:crypto/crypto.dart';

class PasswordHasher {
  // Salt fijo de aplicación (no es reemplazo de un salt por usuario,
  // pero es más que suficiente para una app local sin backend).
  static const _appSalt = 'linguaquest_local_salt_v1';

  static String hash(String rawPassword) {
    final bytes = utf8.encode(rawPassword + _appSalt);
    return sha256.convert(bytes).toString();
  }

  static bool verify(String rawPassword, String storedHash) {
    return hash(rawPassword) == storedHash;
  }
}