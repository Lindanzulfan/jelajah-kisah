// Model kuis dari quiz.json. Dart murni.

enum QuestionType {
  /// Jawaban ada di teks.
  literal,

  /// Perlu menyimpulkan.
  inferential,

  /// Pendapat anak, semua jawaban diterima.
  reflective;

  static QuestionType? fromName(String name) {
    for (final type in values) {
      if (type.name == name) return type;
    }
    return null;
  }
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.type,
    required this.prompt,
    required this.options,
    this.answer,
    this.explanation,
    this.hintPage,
  });

  final String id;
  final QuestionType type;
  final String prompt;
  final List<String> options;

  /// Indeks pilihan yang benar. Null untuk soal reflektif.
  final int? answer;
  final String? explanation;
  final String? hintPage;
}

class Quiz {
  const Quiz({
    required this.schemaVersion,
    required this.storyId,
    required this.questions,
  });

  final int schemaVersion;
  final String storyId;
  final List<QuizQuestion> questions;
}
