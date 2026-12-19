// Penyimpanan percobaan kuis (KUI-03). Dart murni.

abstract interface class QuizAttemptRepository {
  /// Menyimpan satu jawaban. [isCorrect] null untuk soal reflektif.
  Future<void> record({
    required String profileId,
    required String storyId,
    required String questionId,
    required int selectedIndex,
    required bool? isCorrect,
    required int attemptNo,
  });
}
