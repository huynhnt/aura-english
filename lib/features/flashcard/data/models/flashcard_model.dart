import 'package:aura_english/features/flashcard/domain/entities/flashcard.dart';

class FlashcardModel extends Flashcard {
  FlashcardModel({
    required super.id,
    required super.vocabulary,
    required super.definition,
    super.audioUrl,
    super.imageUrl,
  });

  factory FlashcardModel.fromJson(Map<String, dynamic> json) {
    return FlashcardModel(
      id: json['id'],
      vocabulary: json['vocabulary'],
      definition: json['definition'],
      audioUrl: json['audioUrl'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vocabulary': vocabulary,
      'definition': definition,
      'audioUrl': audioUrl,
      'imageUrl': imageUrl,
    };
  }
}

final List<Flashcard> mockFlashcards = [
  Flashcard(
    id: '1',
    vocabulary: 'Ethereal',
    definition: 'Extremely light and delicate, as if not of this world.',
    audioUrl: 'https://www.oxfordlearnersdictionaries.com/media/english/uk_pron/e/eth/ether/ethereal__gb_1.mp3',
  ),
  Flashcard(
    id: '2',
    vocabulary: 'Serendipity',
    definition: 'The occurrence and development of events by chance in a happy or beneficial way.',
    audioUrl: 'https://www.oxfordlearnersdictionaries.com/media/english/uk_pron/s/ser/seren/serendipity__gb_1.mp3',
  ),
  Flashcard(
    id: '3',
    vocabulary: 'Ephemeral',
    definition: 'Lasting for a very short time.',
    audioUrl: 'https://www.oxfordlearnersdictionaries.com/media/english/uk_pron/e/eph/ephem/ephemeral__gb_1.mp3',
  ),
];
