class MotivationalTips {
  MotivationalTips._();

  static const List<String> tips = [
    'Practicar 5 minutos al día es mejor que 1 hora una vez por semana.',
    'Tu cerebro consolida el vocabulario mientras duermes. ¡No te saltes el descanso!',
    'Equivocarte es parte del proceso: cada error refuerza la memoria.',
    'Repetir un verbo en distintos contextos ayuda a fijarlo mejor que memorizarlo aislado.',
    'Los verbos irregulares en inglés no siguen reglas, pero se repiten mucho: ¡vale la pena dominarlos!',
    'Una racha constante entrena mejor que sesiones largas pero esporádicas.',
    'Asociar una palabra con una imagen mental la hace mucho más fácil de recordar.',
    'Aprender un idioma es un maratón, no una carrera de velocidad.',
  ];

  static String random() {
    final list = List<String>.from(tips)..shuffle();
    return list.first;
  }
}