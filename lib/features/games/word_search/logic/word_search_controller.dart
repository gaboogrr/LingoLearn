import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/audio/sound_service.dart';
import '../models/word_search_models.dart';
import '../data/body_parts_words_data.dart';
import 'word_search_generator.dart';

class WordSearchController extends ChangeNotifier {
  static const int wordsPerRound = 8;
  static const int secondsTotal = 180;

  late List<List<String>> grid;
  late List<PlacedWord> words;

  final List<GridCell> _selection = [];
  List<GridCell> get selection => List.unmodifiable(_selection);

  int wrongAttempts = 0;
  int secondsRemaining = secondsTotal;
  bool isGameCompleted = false;

  Timer? _timer;

  int get foundCount => words.where((w) => w.isFound).length;
  int get totalWords => words.length;
  int get score => foundCount * 10;

  void startNewGame() {
    final chosen = BodyPartsWordsData.randomSet(wordsPerRound);
    final (g, placed) = WordSearchGenerator.generate(chosen);
    grid = g;
    words = placed;
    _selection.clear();
    wrongAttempts = 0;
    secondsRemaining = secondsTotal;
    isGameCompleted = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      secondsRemaining--;
      if (secondsRemaining <= 0) {
        secondsRemaining = 0;
        _finish();
      }
      notifyListeners();
    });

    notifyListeners();
  }

  void onCellTouched(GridCell cell) {
    if (isGameCompleted) return;
    if (_selection.isEmpty) {
      _selection.add(cell);
      notifyListeners();
      return;
    }

    final start = _selection.first;
    final path = _straightPathBetween(start, cell);
    if (path != null) {
      _selection
        ..clear()
        ..addAll(path);
      notifyListeners();
    }
  }

  /// Se llama al soltar el dedo: valida la selección actual y
  /// devuelve el resultado para que la UI muestre feedback.
  SelectionResult onSelectionEnd() {
    if (_selection.length < 2) {
      _selection.clear();
      notifyListeners();
      return SelectionResult.none;
    }

    final letters = _selection.map((c) => grid[c.row][c.col]).join();
    final reversed = letters.split('').reversed.join();

    PlacedWord? match;
    for (final w in words) {
      if (w.isFound) continue;
      if (_sameCells(w.cells, _selection) && (w.word == letters || w.word == reversed)) {
        match = w;
        break;
      }
    }

    SelectionResult result;
    if (match != null) {
      match.isFound = true;
      result = SelectionResult.correct;
      SoundService().playCorrectFind(); // 🔊 palabra encontrada
      if (foundCount == totalWords) _finish();
    } else {
      wrongAttempts++;
      result = SelectionResult.incorrect;
      SoundService().playFail(); // 🔊 selección incorrecta
    }

    _selection.clear();
    notifyListeners();
    return result;
  }

  bool _sameCells(List<GridCell> a, List<GridCell> b) {
    if (a.length != b.length) return false;
    final aSet = a.toSet();
    final bSet = b.toSet();
    return aSet.length == bSet.length && aSet.containsAll(bSet);
  }

  List<GridCell>? _straightPathBetween(GridCell start, GridCell end) {
    final dr = end.row - start.row;
    final dc = end.col - start.col;
    if (dr == 0 && dc == 0) return [start];

    final steps = [dr.abs(), dc.abs()].reduce((a, b) => a > b ? a : b);
    final isHorizontal = dr == 0;
    final isVertical = dc == 0;
    final isDiagonal = dr.abs() == dc.abs();
    if (!isHorizontal && !isVertical && !isDiagonal) return null;

    final stepR = dr == 0 ? 0 : (dr ~/ dr.abs());
    final stepC = dc == 0 ? 0 : (dc ~/ dc.abs());

    return List.generate(
      steps + 1,
          (i) => GridCell(start.row + stepR * i, start.col + stepC * i),
    );
  }

  void _finish() {
    isGameCompleted = true;
    _timer?.cancel();

    if (foundCount == totalWords) {
      SoundService().playVictory(); // 🔊 completó todas las palabras
    } else {
      SoundService().playError(); // 🔊 se acabó el tiempo sin terminar
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}