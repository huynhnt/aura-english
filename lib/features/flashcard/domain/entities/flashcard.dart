class Flashcard {
  final String id;
  final String vocabulary;
  final String definition;
  final String? audioUrl;
  final String? imageUrl;

  Flashcard({
    required this.id,
    required this.vocabulary,
    required this.definition,
    this.audioUrl,
    this.imageUrl,
  });

  Flashcard copyWith({
    String? id,
    String? vocabulary,
    String? definition,
    String? audioUrl,
    String? imageUrl,
  }) {
    return Flashcard(
      id: id ?? this.id,
      vocabulary: vocabulary ?? this.vocabulary,
      definition: definition ?? this.definition,
      audioUrl: audioUrl ?? this.audioUrl,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
