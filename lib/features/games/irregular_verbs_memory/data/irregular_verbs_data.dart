class IrregularVerb {
  final String base;   // infinitivo: "go"
  final String past;   // pasado: "went"

  const IrregularVerb({required this.base, required this.past});
}

class IrregularVerbsData {
  IrregularVerbsData._();

  static const List<IrregularVerb> all = [
    IrregularVerb(base: 'go', past: 'went'),
    IrregularVerb(base: 'eat', past: 'ate'),
    IrregularVerb(base: 'see', past: 'saw'),
    IrregularVerb(base: 'take', past: 'took'),
    IrregularVerb(base: 'write', past: 'wrote'),
    IrregularVerb(base: 'speak', past: 'spoke'),
    IrregularVerb(base: 'drink', past: 'drank'),
    IrregularVerb(base: 'run', past: 'ran'),
    IrregularVerb(base: 'come', past: 'came'),
    IrregularVerb(base: 'give', past: 'gave'),
    IrregularVerb(base: 'buy', past: 'bought'),
    IrregularVerb(base: 'think', past: 'thought'),
    IrregularVerb(base: 'sleep', past: 'slept'),
    IrregularVerb(base: 'break', past: 'broke'),
    IrregularVerb(base: 'sing', past: 'sang'),
  ];

  /// Selecciona [count] verbos al azar para una partida.
  static List<IrregularVerb> randomSet(int count) {
    final shuffled = List<IrregularVerb>.from(all)..shuffle();
    return shuffled.take(count).toList();
  }
}