import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal() {
    // Precalentamos el pool para reducir el retraso del primer sonido
    for (final player in _pool) {
      player.setPlayerMode(PlayerMode.lowLatency);
    }
  }

  // Pool de reproductores para permitir sonidos superpuestos
  // (ej: dos errores seguidos, o dos aciertos seguidos)
  final List<AudioPlayer> _pool = List.generate(4, (_) => AudioPlayer());
  int _poolIndex = 0;

  AudioPlayer _nextPlayer() {
    final player = _pool[_poolIndex];
    _poolIndex = (_poolIndex + 1) % _pool.length;
    return player;
  }

  Future<void> _playSound(String assetPath) async {
    final player = _nextPlayer();
    await player.stop();
    await player.play(AssetSource(assetPath));
  }

  /// Se reproduce al encontrar una palabra correcta (sopa de letras)
  /// o al encontrar un par correcto (memorama)
  Future<void> playCorrectFind() async {
    await _playSound('sounds/encontrar_correcto.mp3');
  }

  /// Se reproduce cuando el jugador PIERDE el juego
  Future<void> playError() async {
    await _playSound('sounds/error.mp3');
  }

  /// Se reproduce cuando falla al seleccionar un par en el memorama (sale la X)
  Future<void> playFail() async {
    await _playSound('sounds/fallar.mp3');
  }

  /// Se reproduce cuando gana / completa con éxito cualquier juego
  Future<void> playVictory() async {
    await _playSound('sounds/victoria_completa.mp3');
  }
}