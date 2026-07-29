enum SelectionResult { none, correct, incorrect }

class GridCell {
  final int row;
  final int col;
  const GridCell(this.row, this.col);

  @override
  bool operator ==(Object other) =>
      other is GridCell && other.row == row && other.col == col;

  @override
  int get hashCode => row * 1000 + col;
}

class PlacedWord {
  final String word;
  final List<GridCell> cells; // en orden, de inicio a fin
  bool isFound;

  PlacedWord({
    required this.word,
    required this.cells,
    this.isFound = false,
  });
}