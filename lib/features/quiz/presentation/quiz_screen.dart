import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../story/data/story_providers.dart';
import '../domain/quiz_rules.dart';
import 'hint_page_sheet.dart';
import 'quiz_controller.dart';
import 'quiz_feedback.dart';
import 'quiz_option_button.dart';

/// Layar kuis di `/story/:storyId/quiz` (KUI-01 s.d. KUI-03).
class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key, required this.storyId});

  final String storyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quiz = ref.watch(quizControllerProvider(storyId));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          iconSize: 32,
          tooltip: AppStrings.backToMap,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.go('/map'),
        ),
        title: const Text(AppStrings.quizTitle),
      ),
      body: SafeArea(
        child: switch (quiz) {
          AsyncData(:final value) => _QuizBody(storyId: storyId, state: value),
          AsyncError(:final error, :final stackTrace) => _error(context, error, stackTrace),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }

  Widget _error(BuildContext context, Object error, StackTrace stackTrace) {
    debugPrint('Kuis $storyId gagal dimuat: $error\n$stackTrace');
    return ErrorView(
      message: AppStrings.errorStoryLoad,
      actionLabel: AppStrings.backToMap,
      onAction: () => context.go('/map'),
    );
  }
}

class _QuizBody extends ConsumerWidget {
  const _QuizBody({required this.storyId, required this.state});

  final String storyId;
  final QuizState state;

  OptionLook _look(QuizSession s, int i) {
    if (s.tried.contains(i)) {
      final last = i == s.tried.last;
      return switch (s.outcome) {
        AnswerOutcome.correct || AnswerOutcome.thanked when last => OptionLook.chosen,
        _ => OptionLook.tried,
      };
    }
    if (s.outcome == AnswerOutcome.revealed && i == s.question.answer) {
      return OptionLook.revealed;
    }
    return s.canAnswer ? OptionLook.normal : OptionLook.inactive;
  }

  void _showHint(BuildContext context, WidgetRef ref, String pageId) {
    final page = state.story.pages[pageId];
    if (page == null) return;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => HintPageSheet(
        page: page,
        level: StoryTextLevel.values[state.story.level.index],
        imagePath: ref.read(storyRepositoryProvider).assetPath(storyId, page.image),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(quizControllerProvider(storyId).notifier);
    final s = state.session;
    if (s.isFinished) return const Center(child: CircularProgressIndicator());
    final q = s.question;
    final theme = Theme.of(context);
    final outcome = s.outcome;
    final hint = q.hintPage;
    final isLast = s.index == s.questionCount - 1;

    return ListView(
      key: ValueKey('question-${q.id}'),
      padding: const EdgeInsets.all(24),
      children: [
        Text(AppStrings.quizProgress(s.index + 1, s.questionCount),
            style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Text(q.prompt,
                key: const ValueKey('quiz-prompt'),
                style: theme.textTheme.headlineSmall),
          ),
          IconButton.filledTonal(
            key: const ValueKey('quiz-listen'),
            tooltip: AppStrings.quizListen,
            iconSize: 32,
            constraints: const BoxConstraints(minWidth: 64, minHeight: 64),
            onPressed: controller.readQuestion,
            icon: const Icon(Icons.volume_up_rounded),
          ),
        ]),
        const SizedBox(height: 16),
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: QuizOptionButton(
              key: ValueKey('option-$i'),
              label: q.options[i],
              look: _look(s, i),
              onPressed: s.canAnswer && !s.tried.contains(i)
                  ? () => controller.answer(i)
                  : null,
            ),
          ),
        if (outcome != null) ...[
          const SizedBox(height: 4),
          QuizFeedback(
            question: q,
            outcome: outcome,
            onHint: hint == null ? null : () => _showHint(context, ref, hint),
          ),
        ],
        if (s.canContinue) ...[
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              key: const ValueKey('quiz-next'),
              onPressed: () async {
                final done = await controller.next();
                if (done && context.mounted) context.go('/story/$storyId/reward');
              },
              icon: Icon(isLast ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded,
                  size: 32),
              label: Text(isLast ? AppStrings.quizFinish : AppStrings.quizNext),
            ),
          ),
        ],
      ],
    );
  }
}
