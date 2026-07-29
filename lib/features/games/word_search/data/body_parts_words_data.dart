class BodyPartsWordsData {
  BodyPartsWordsData._();

  static const List<String> all = [
    'HEAD', 'EYE', 'EAR', 'NOSE', 'MOUTH', 'HAND', 'ARM', 'LEG',
    'FOOT', 'KNEE', 'NECK', 'HAIR', 'CHEST', 'BACK', 'ELBOW',
    'ANKLE', 'FINGER', 'TOE', 'CHIN', 'LIP',
  ];

  /// Selecciona [count] palabras al azar para una partida.
  static List<String> randomSet(int count) {
    final shuffled = List<String>.from(all)..shuffle();
    return shuffled.take(count).toList();
  }
}