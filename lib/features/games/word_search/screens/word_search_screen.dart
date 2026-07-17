import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../shared/widgets/coming_soon_view.dart';

class WordSearchScreen extends StatelessWidget {
  const WordSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonView(
      title: 'Partes del Cuerpo: Sopa de Letras',
      description: 'Muy pronto podrás encontrar palabras escondidas '
          'relacionadas con el cuerpo humano contra el reloj.',
      icon: Icons.grid_on_rounded,
      color: AppColors.warning,
    );
  }
}