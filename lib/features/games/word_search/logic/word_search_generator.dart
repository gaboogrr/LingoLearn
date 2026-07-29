import 'dart:math';
import '../models/word_search_models.dart';

class WordSearchGenerator {
  WordSearchGenerator._();

  static const int gridSize = 12;

  static const List<List<int>> _directions = [
    [0, 1], [0, -1], [1, 0], [-1, 0],
    [1, 1], [1, -1], [-1, 1], [-1, -1],
  ];

  /// Genera una grilla de letras y coloca las [words] dentro.
  /// Devuelve la grilla y la lista de palabras efectivamente colocadas.
  static (List<List<String>>, List<PlacedWord>) generate(List<String> words) {
    final rnd = Random();
    final grid = List.generate(gridSize, (_) => List.filled(gridSize, ''));
    final placed = <PlacedWord>[];

    for (final word in words) {
      bool success = false;
      for (int attempt = 0; attempt < 60 && !success; attempt++) {
        final dir = _directions[rnd.nextInt(_directions.length)];
        final row = rnd.nextInt(gridSize);
        final col = rnd.nextInt(gridSize);
        final endRow = row + dir[0] * (word.length - 1);
        final endCol = col + dir[1] * (word.length - 1);

        if (endRow < 0 || endRow >= gridSize || endCol < 0 || endCol >= gridSize) {
          continue;
        }

        final cells = <GridCell>[];
        bool fits = true;
        for (int i = 0; i < word.length; i++) {
          final r = row + dir[0] * i;
          final c = col + dir[1] * i;
          final existing = grid[r][c];
          if (existing.isNotEmpty && existing != word[i]) {
            fits = false;
            break;
          }
          cells.add(GridCell(r, c));
        }

        if (!fits) continue;

        for (int i = 0; i < word.length; i++) {
          grid[cells[i].row][cells[i].col] = word[i];
        }
        placed.add(PlacedWord(word: word, cells: cells));
        success = true;
      }
    }

    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        if (grid[r][c].isEmpty) {
          grid[r][c] = letters[rnd.nextInt(letters.length)];
        }
      }
    }

    return (grid, placed);
  }
}