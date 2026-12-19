import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../story/domain/quiz.dart';
import '../domain/quiz_rules.dart';

/// Umpan balik setelah menjawab. Nada menyemangati, tanpa merah (D-006).
class QuizFeedback extends StatelessWidget {
  const QuizFeedback({
    super.key,
    required this.question,
    required this.outcome,
    required this.onHint,
  });

  final QuizQuestion question;
  final AnswerOutcome outcome;

  /// Membuka halaman petunjuk. Null jika soal tidak punya hintPage.
  final VoidCallback? onHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final explanation = question.explanation;
    final (IconData icon, String title) = switch (outcome) {
      AnswerOutcome.correct => (Icons.celebration_rounded, AppStrings.quizCorrect),
      AnswerOutcome.firstMiss => (Icons.lightbulb_rounded, AppStrings.quizTryAgain),
      AnswerOutcome.revealed => (Icons.favorite_rounded,
          '${AppStrings.quizRevealIntro} "${question.options[question.answer!]}". '
              '${AppStrings.quizRevealEncourage}'),
      AnswerOutcome.thanked => (Icons.favorite_rounded, AppStrings.quizThanks),
    };
    final showExplanation = explanation != null && outcome != AnswerOutcome.thanked;
    return Container(
      key: const ValueKey('quiz-feedback'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Icon(icon, size: 32, color: theme.colorScheme.onSecondaryContainer),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
          ]),
          if (showExplanation) ...[
            const SizedBox(height: 8),
            Text(explanation, style: theme.textTheme.bodyLarge),
          ],
          if (outcome == AnswerOutcome.firstMiss && onHint != null) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const ValueKey('quiz-hint'),
                style: OutlinedButton.styleFrom(minimumSize: const Size(64, 56)),
                onPressed: onHint,
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text(AppStrings.quizHint),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
