import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/audio/sound_service.dart';
import '../data/irregular_verbs_data.dart';
import '../models/verb_card_model.dart';

enum RoundResult { none, match, mismatch }

class MemoryGameController extends ChangeNotifier {
  static const int pairCount = 10; // 10 pares = 20 cartas, ideal para tablet

  List<VerbCardModel> cards = [];
  final List<String> _flippedCardIds = [];

  int matches = 0;
  int mistakes = 0;
  bool isBusy = false; // bloquea input mientras se evalúa una pareja
  bool isGameCompleted = false;
  RoundResult lastResult = RoundResult.none;

  int get totalPairs => pairCount;
  int get score {
    // Puntaje simple: 100 por par - penalización leve por error
    final base = matches * 100;
    final penalty = mistakes * 10;
    return (base - penalty).clamp(0, 999);
  }

  void startNewGame() {
    final verbs = IrregularVerbsData.randomSet(pairCount);
    final newCards = <VerbCardModel>[];

    for (final verb in verbs) {
      newCards.add(VerbCardModel(
        id: 'base_${verb.base}',
        verbId: verb.base,
        label: verb.base,
        type: VerbCardType.base,
      ));
      newCards.add(VerbCardModel(
        id: 'past_${verb.base}',
        verbId: verb.base,
        label: verb.past,
        type: VerbCardType.past,
      ));
    }

    newCards.shuffle();

    cards = newCards;
    _flippedCardIds.clear();
    matches = 0;
    mistakes = 0;
    isBusy = false;
    isGameCompleted = false;
    lastResult = RoundResult.none;
    notifyListeners();
  }

  /// Retorna el resultado de la jugada (para disparar feedback visual desde la UI)
  Future<RoundResult> onCardTapped(String cardId) async {
    if (isBusy || isGameCompleted) return RoundResult.none;

    final card = cards.firstWhere((c) => c.id == cardId);
    if (card.isFaceUp || card.isMatched) return RoundResult.none;
    if (_flippedCardIds.length >= 2) return RoundResult.none;

    card.isFaceUp = true;
    _flippedCardIds.add(cardId);
    notifyListeners();

    if (_flippedCardIds.length < 2) {
      return RoundResult.none;
    }

    isBusy = true;
    notifyListeners();

    final firstCard = cards.firstWhere((c) => c.id == _flippedCardIds[0]);
    final secondCard = cards.firstWhere((c) => c.id == _flippedCardIds[1]);
    final isMatch = firstCard.verbId == secondCard.verbId;

    // Pequeña pausa para que el usuario alcance a ver ambas cartas
    await Future.delayed(const Duration(milliseconds: 550));

    if (isMatch) {
      firstCard.isMatched = true;
      secondCard.isMatched = true;
      matches++;
      lastResult = RoundResult.match;
      SoundService().playCorrectFind(); // 🔊 par correcto encontrado
    } else {
      firstCard.isFaceUp = false;
      secondCard.isFaceUp = false;
      mistakes++;
      lastResult = RoundResult.mismatch;
      SoundService().playFail(); // 🔊 par incorrecto (la X)
    }

    _flippedCardIds.clear();
    isBusy = false;

    if (matches == pairCount) {
      isGameCompleted = true;
      SoundService().playVictory(); // 🔊 completó todos los pares
    }

    notifyListeners();
    return lastResult;
  }
}