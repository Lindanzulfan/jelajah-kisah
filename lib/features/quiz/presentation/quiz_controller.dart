import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings/app_strings.dart';
import '../../profile/data/active_profile_provider.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/catalog.dart';
import '../../story/domain/story.dart';
import '../data/drift_quiz_attempt_repository.dart';
import '../domain/quiz_rules.dart';

@immutable
class QuizState {
  const QuizState({required this.story, required this.session});

  final Story story;
  final QuizSession session;

  /// KUI-02: soal dibacakan otomatis untuk jenjang A dan B.
  bool get autoRead => story.level != StoryLevel.c;

  QuizState withSession(QuizSession session) =>
      QuizState(story: story, session: session);
}

/// Logika layar kuis (KUI-01 s.d. KUI-03). Menyimpan setiap percobaan dan
/// menandai cerita selesai saat soal terakhir dilewati.
class QuizController extends AsyncNotifier<QuizState> {
  QuizController(this.storyId);

  final String storyId;

  @override
  Future<QuizState> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final story = await repo.loadStory(storyId);
    final quiz = await repo.loadQuiz(storyId);
    final speech = ref.read(speechProvider);
    ref.onDispose(() => unawaited(speech.stop()));
    final state = QuizState(story: story, session: QuizSession.start(quiz));
    if (state.autoRead) Future.microtask(readQuestion);
    return state;
  }

  /// Membacakan soal dan semua pilihan (tombol speaker, atau otomatis A dan B).
  Future<void> readQuestion() async {
    final s = state.value;
    if (s == null || s.session.isFinished) return;
    final q = s.session.question;
    await _speakAll([q.prompt, ...q.options], s.session);
  }

  Future<void> _speakAll(List<String> texts, QuizSession session) async {
    final speech = ref.read(speechProvider);
    try {
      for (final text in texts) {
        // Berhenti jika anak sudah menjawab atau pindah soal.
        if (!ref.mounted || !identical(state.value?.session, session)) return;
        await speech.speak(text);
      }
    } catch (e) {
      debugPrint('Soal kuis gagal dibacakan: $e');
    }
  }

  Future<void> answer(int option) async {
    final s = state.value;
    if (s == null) return;
    final before = s.session;
    final after = before.answer(option);
    if (identical(after, before)) return;
    state = AsyncData(s.withSession(after));
    await ref.read(speechProvider).stop();
    unawaited(_record(before, option));
    if (s.autoRead) unawaited(_speakFeedback(after));
  }

  Future<void> _record(QuizSession before, int option) async {
    final profileId = ref.read(activeProfileIdProvider);
    if (profileId == null) return;
    try {
      await ref.read(quizAttemptRepositoryProvider).record(
            profileId: profileId,
            storyId: storyId,
            questionId: before.question.id,
            selectedIndex: option,
            isCorrect: isCorrectFor(before.question, option),
            attemptNo: before.nextAttemptNo,
          );
    } catch (e, st) {
      debugPrint('Gagal menyimpan jawaban kuis: $e\n$st');
    }
  }

  Future<void> _speakFeedback(QuizSession session) {
    final q = session.question;
    final explanation = q.explanation;
    final texts = switch (session.outcome) {
      AnswerOutcome.correct => [AppStrings.quizCorrect],
      AnswerOutcome.firstMiss => [AppStrings.quizTryAgain, ?explanation],
      AnswerOutcome.revealed => [
          AppStrings.quizRevealIntro,
          q.options[q.answer!],
          AppStrings.quizRevealEncourage,
        ],
      AnswerOutcome.thanked => [AppStrings.quizThanks],
      null => <String>[],
    };
    return _speakAll(texts, session);
  }

  /// Lanjut ke soal berikutnya. Mengembalikan true jika kuis selesai.
  Future<bool> next() async {
    final s = state.value;
    if (s == null || !s.session.canContinue) return false;
    final session = s.session.next();
    state = AsyncData(s.withSession(session));
    await ref.read(speechProvider).stop();
    if (session.isFinished) {
      await _complete();
      return true;
    }
    if (s.autoRead) unawaited(readQuestion());
    return false;
  }

  /// Menandai cerita selesai (BRD-01, dipakai peta di M6).
  Future<void> _complete() async {
    final profileId = ref.read(activeProfileIdProvider);
    if (profileId == null) return;
    try {
      await ref.read(progressRepositoryProvider).markCompleted(profileId, storyId);
    } catch (e, st) {
      debugPrint('Gagal menandai $storyId selesai: $e\n$st');
    }
  }
}

final quizControllerProvider = AsyncNotifierProvider.autoDispose
    .family<QuizController, QuizState, String>(
  QuizController.new,
  retry: (retryCount, error) => null,
);
