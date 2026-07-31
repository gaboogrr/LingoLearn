class IrregularVerb {
  final String base;   // infinitivo: "go"
  final String past;   // pasado: "went"

  const IrregularVerb({required this.base, required this.past});
}

class IrregularVerbsData {
  IrregularVerbsData._();

  static const List<IrregularVerb> all = [
    IrregularVerb(base: 'be', past: 'was/were'),
    IrregularVerb(base: 'become', past: 'became'),
    IrregularVerb(base: 'begin', past: 'began'),
    IrregularVerb(base: 'break', past: 'broke'),
    IrregularVerb(base: 'bring', past: 'brought'),
    IrregularVerb(base: 'build', past: 'built'),
    IrregularVerb(base: 'catch', past: 'caught'),
    IrregularVerb(base: 'choose', past: 'chose'),
    IrregularVerb(base: 'cost', past: 'cost'),
    IrregularVerb(base: 'cut', past: 'cut'),
    IrregularVerb(base: 'do', past: 'did'),
    IrregularVerb(base: 'drink', past: 'drank'),
    IrregularVerb(base: 'draw', past: 'drew'),
    IrregularVerb(base: 'drive', past: 'drove'),
    IrregularVerb(base: 'fall', past: 'fell'),
    IrregularVerb(base: 'feed', past: 'fed'),
    IrregularVerb(base: 'feel', past: 'felt'),
    IrregularVerb(base: 'fight', past: 'fought'),
    IrregularVerb(base: 'find', past: 'found'),
    IrregularVerb(base: 'fly', past: 'flew'),
    IrregularVerb(base: 'forget', past: 'forgot'),
    IrregularVerb(base: 'get', past: 'got'),
    IrregularVerb(base: 'grow', past: 'grew'),
    IrregularVerb(base: 'have', past: 'had'),
    IrregularVerb(base: 'hear', past: 'heard'),
    IrregularVerb(base: 'hide', past: 'hid'),
    IrregularVerb(base: 'hit', past: 'hit'),
    IrregularVerb(base: 'hold', past: 'held'),
    IrregularVerb(base: 'hurt', past: 'hurt'),
    IrregularVerb(base: 'keep', past: 'kept'),
    IrregularVerb(base: 'know', past: 'knew'),
    IrregularVerb(base: 'lead', past: 'led'),
    IrregularVerb(base: 'leave', past: 'left'),
    IrregularVerb(base: 'lend', past: 'lent'),
    IrregularVerb(base: 'lose', past: 'lost'),
    IrregularVerb(base: 'make', past: 'made'),
    IrregularVerb(base: 'meet', past: 'met'),
    IrregularVerb(base: 'pay', past: 'paid'),
    IrregularVerb(base: 'put', past: 'put'),
    IrregularVerb(base: 'read', past: 'read'),
    IrregularVerb(base: 'ride', past: 'rode'),
    IrregularVerb(base: 'ring', past: 'rang'),
    IrregularVerb(base: 'say', past: 'said'),
    IrregularVerb(base: 'sell', past: 'sold'),
    IrregularVerb(base: 'send', past: 'sent'),
    IrregularVerb(base: 'shake', past: 'shook'),
    IrregularVerb(base: 'shut', past: 'shut'),
    IrregularVerb(base: 'sit', past: 'sat'),
    IrregularVerb(base: 'spend', past: 'spent'),
    IrregularVerb(base: 'steal', past: 'stole'),
    IrregularVerb(base: 'swim', past: 'swam'),
    IrregularVerb(base: 'teach', past: 'taught'),
    IrregularVerb(base: 'tell', past: 'told'),
    IrregularVerb(base: 'understand', past: 'understood'),
  ];

  /// Selecciona [count] verbos al azar para una partida.
  static List<IrregularVerb> randomSet(int count) {
    final shuffled = List<IrregularVerb>.from(all)..shuffle();
    return shuffled.take(count).toList();
  }
}