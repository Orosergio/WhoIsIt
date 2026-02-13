enum Gender { male, female }

class RelativeInput {
  final String id;
  final String label;

  const RelativeInput({required this.id, required this.label});
}

class RelativeResult {
  final String hanzi;
  final String pinyin;
  final String english;
  final String? emoji;

  const RelativeResult({
    required this.hanzi,
    required this.pinyin,
    required this.english,
    this.emoji,
  });

  @override
  String toString() {
    return '$hanzi ($pinyin) - $english';
  }
}
