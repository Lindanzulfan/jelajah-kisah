import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/quiz/domain/quiz_rules.dart';
import 'package:jelajah_kisah/features/story/domain/quiz.dart';

import '../../story/story_fixture.dart';

void main() {
  final quiz = quizFrom(fixtureJson('cerita-uji/quiz.json'));
  final literal = quiz.questions[0]; // answer 0
  final reflective = quiz.questions[2];

  group('KUI-03: evaluateAnswer', () {
    test('KUI-03: tepat, keliru pertama, lalu keliru kedua', () {
      expect(evaluateAnswer(literal, 0, 1), AnswerOutcome.correct);
      expect(evaluateAnswer(literal, 2, 1), AnswerOutcome.firstMiss);
      expect(evaluateAnswer(literal, 2, 2), AnswerOutcome.revealed);
      expect(evaluateAnswer(literal, 0, 2), AnswerOutcome.correct,
          reason: 'tepat di kesempatan kedua');
    });

    test('KUI-01: soal reflektif menerima semua jawaban', () {
      for (var i = 0; i < reflective.options.length; i++) {
        expect(evaluateAnswer(reflective, i, 1), AnswerOutcome.thanked);
        expect(isCorrectFor(reflective, i), isNull);
      }
      expect(isCorrectFor(literal, 0), isTrue);
      expect(isCorrectFor(literal, 1), isFalse);
    });
  });

  group('KUI-03: QuizSession', () {
    test('KUI-03: keliru pertama memberi satu kesempatan lagi, pilihan yang sama tidak dihitung', () {
      var s = QuizSession.start(quiz).answer(1);
      expect(s.outcome, AnswerOutcome.firstMiss);
      expect(s.canAnswer, isTrue);
      expect(s.canContinue, isFalse);
      expect(s.nextAttemptNo, 2);
      expect(identical(s.answer(1), s), isTrue, reason: 'pilihan yang sudah dicoba');

      s = s.answer(2);
      expect(s.outcome, AnswerOutcome.revealed);
      expect(s.tried, [1, 2]);
      expect(s.canAnswer, isFalse);
      expect(s.canContinue, isTrue);
    });

    test('KUI-01: kuis berjalan sampai selesai dan tidak bisa dilompati', () {
      var s = QuizSession.start(quiz);
      expect(s.questionCount, 3);
      expect(identical(s.next(), s), isTrue, reason: 'belum menjawab');
      s = s.answer(0).next(); // q1 tepat
      expect(s.index, 1);
      expect(s.tried, isEmpty);
      s = s.answer(1).answer(2).next(); // q2 dua kali keliru
      s = s.answer(2); // q3 reflektif
      expect(s.outcome, AnswerOutcome.thanked);
      s = s.next();
      expect(s.isFinished, isTrue);
      expect(s.canAnswer, isFalse);
      expect(identical(s.answer(0), s), isTrue);
    });

    test('KUI-01: indeks pilihan di luar jangkauan diabaikan', () {
      final s = QuizSession.start(quiz);
      expect(identical(s.answer(-1), s), isTrue);
      expect(identical(s.answer(3), s), isTrue);
    });

    test('KUI-01: tipe soal fixture mencampur literal, inferensial, reflektif', () {
      expect(quiz.questions.map((q) => q.type).toSet(), QuestionType.values.toSet());
    });
  });
}
