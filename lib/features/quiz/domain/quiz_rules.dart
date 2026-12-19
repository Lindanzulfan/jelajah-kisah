// Aturan kuis tanpa hukuman (KUI-01, KUI-03, D-006). Fungsi murni, Dart murni.

import '../../story/domain/quiz.dart';

enum AnswerOutcome {
  /// Jawaban tepat.
  correct,

  /// Keliru pertama: tampilkan penjelasan, petunjuk halaman, satu kesempatan lagi.
  firstMiss,

  /// Keliru kedua: tampilkan jawaban yang benar dengan nada menyemangati.
  revealed,

  /// Soal reflektif: semua jawaban diterima.
  thanked,
}

/// Hasil menjawab soal [q] dengan pilihan [selected] pada percobaan ke-[attemptNo] (1 atau 2).
AnswerOutcome evaluateAnswer(QuizQuestion q, int selected, int attemptNo) {
  if (q.type == QuestionType.reflective) return AnswerOutcome.thanked;
  if (selected == q.answer) return AnswerOutcome.correct;
  return attemptNo <= 1 ? AnswerOutcome.firstMiss : AnswerOutcome.revealed;
}

/// Nilai `isCorrect` untuk tabel quiz_attempts. Null untuk soal reflektif.
bool? isCorrectFor(QuizQuestion q, int selected) =>
    q.type == QuestionType.reflective ? null : selected == q.answer;

/// Posisi anak di dalam kuis. Immutable: setiap aksi menghasilkan sesi baru.
class QuizSession {
  const QuizSession._(this.quiz, this.index, this.tried, this.outcome);

  QuizSession.start(Quiz quiz) : this._(quiz, 0, const [], null);

  final Quiz quiz;

  /// Indeks soal sekarang. Sama dengan jumlah soal jika kuis selesai.
  final int index;

  /// Pilihan yang sudah dicoba di soal ini, berurutan.
  final List<int> tried;

  /// Hasil jawaban terakhir di soal ini. Null jika belum menjawab.
  final AnswerOutcome? outcome;

  bool get isFinished => index >= quiz.questions.length;
  QuizQuestion get question => quiz.questions[index];
  int get questionCount => quiz.questions.length;

  /// Anak masih bisa memilih: belum menjawab, atau baru keliru sekali.
  bool get canAnswer => !isFinished && (outcome == null || outcome == AnswerOutcome.firstMiss);

  /// Soal sudah selesai dan tombol Lanjut tampil.
  bool get canContinue => !isFinished && outcome != null && !canAnswer;

  /// Nomor percobaan untuk jawaban berikutnya.
  int get nextAttemptNo => tried.length + 1;

  QuizSession answer(int option) {
    if (!canAnswer || tried.contains(option)) return this;
    if (option < 0 || option >= question.options.length) return this;
    final result = evaluateAnswer(question, option, nextAttemptNo);
    return QuizSession._(quiz, index, List.unmodifiable([...tried, option]), result);
  }

  QuizSession next() {
    if (!canContinue) return this;
    return QuizSession._(quiz, index + 1, const [], null);
  }
}
