import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class MemoryGameScreen extends StatelessWidget {
  const MemoryGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memorama de Verbos')),
      body: const Center(
        child: Text(
          '🚧 Lógica completa en FASE 5\n(Pantalla de carga en FASE 4)',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}