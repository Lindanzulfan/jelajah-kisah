import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../domain/quiz_attempt_repository.dart';

class DriftQuizAttemptRepository implements QuizAttemptRepository {
  DriftQuizAttemptRepository(this._db, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  @override
  Future<void> record({
    required String profileId,
    required String storyId,
    required String questionId,
    required int selectedIndex,
    required bool? isCorrect,
    required int attemptNo,
  }) async {
    await _db.into(_db.quizAttempts).insert(QuizAttemptsCompanion.insert(
          profileId: profileId,
          storyId: storyId,
          questionId: questionId,
          selectedIndex: selectedIndex,
          isCorrect: Value(isCorrect),
          attemptNo: attemptNo,
          answeredAt: _clock(),
        ));
  }
}

final quizAttemptRepositoryProvider = Provider<QuizAttemptRepository>(
    (ref) => DriftQuizAttemptRepository(ref.watch(appDatabaseProvider)));
