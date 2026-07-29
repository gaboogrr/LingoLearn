import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../models/verb_card_model.dart';

class MemoryCardWidget extends StatelessWidget {
  final VerbCardModel card;
  final VoidCallback onTap;

  const MemoryCardWidget({
    super.key,
    required this.card,
    required this.onTap,
  });

  bool get _showFront => card.isFaceUp || card.isMatched;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _showFront ? 1 : 0),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        builder: (context, value, child) {
          final angle = value * pi;
          final isBackHalf = angle > pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0015)
              ..rotateY(angle),
            child: isBackHalf
                ? Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY(pi),
              child: _FrontFace(card: card),
            )
                : const _BackFace(),
          );
        },
      ),
    );
  }
}

class _BackFace extends StatelessWidget {
  const _BackFace();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.translate_rounded, color: Colors.white, size: 30),
      ),
    );
  }
}

class _FrontFace extends StatelessWidget {
  final VerbCardModel card;

  const _FrontFace({required this.card});

  @override
  Widget build(BuildContext context) {
    final color = card.isMatched
        ? AppColors.success
        : (card.type == VerbCardType.base ? AppColors.primary : AppColors.warning);

    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(card.isMatched ? 0.18 : 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            card.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: card.isMatched ? AppColors.success : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}