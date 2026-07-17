enum VerbCardType { base, past }

class VerbCardModel {
  final String id;        // único por carta (base_go, past_go, etc.)
  final String verbId;    // común entre las 2 cartas de un mismo verbo (go)
  final String label;     // texto mostrado: "go" o "went"
  final VerbCardType type;
  bool isFaceUp;
  bool isMatched;

  VerbCardModel({
    required this.id,
    required this.verbId,
    required this.label,
    required this.type,
    this.isFaceUp = false,
    this.isMatched = false,
  });
}