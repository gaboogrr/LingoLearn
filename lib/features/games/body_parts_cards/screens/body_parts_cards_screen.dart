import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class BodyPartsCardsScreen extends StatelessWidget {
  const BodyPartsCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Partes del Cuerpo: Tarjetas')),
      body: const Center(
        child: Text(
          '🚧 Próximamente\nSe implementará en la FASE 5',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}