import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../shared/widgets/coming_soon_view.dart';

class BodyPartsCardsScreen extends StatelessWidget {
  const BodyPartsCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonView(
      title: 'Partes del Cuerpo: El Juego de Tarjetas',
      description: 'Estamos preparando tarjetas ilustradas para aprender '
          'el vocabulario del cuerpo humano de forma visual y divertida.',
      icon: Icons.accessibility_new_rounded,
      color: AppColors.secondary,
    );
  }
}