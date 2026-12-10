class TextAnalysis {
  final int characters;
  final int words;
  final Map<String, int> frequencies;

  TextAnalysis({
    required this.characters,
    required this.words,
    required Map<String, int> frequencies,
  }) : frequencies = Map.unmodifiable(frequencies);
}

class TextAnalyzer {
  static final _word =
      RegExp(r"[\p{L}\p{N}]+(?:['’ʼ][\p{L}\p{N}]+)*", unicode: true);

  static TextAnalysis analyze(String text) {
    final frequencies = <String, int>{};
    var words = 0;
    for (final match in _word.allMatches(text.toLowerCase())) {
      frequencies.update(match[0]!, (value) => value + 1, ifAbsent: () => 1);
      words++;
    }
    return TextAnalysis(
      characters: text.runes.length,
      words: words,
      frequencies: frequencies,
    );
  }
}
