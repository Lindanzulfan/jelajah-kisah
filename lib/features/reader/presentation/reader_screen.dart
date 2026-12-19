import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../story/data/story_providers.dart';
import 'choice_panel.dart';
import 'reader_controller.dart';
import 'reader_nav_bar.dart';
import 'story_illustration.dart';

/// Layar pembaca di `/story/:storyId/read` (Flow 3).
class ReaderScreen extends ConsumerWidget {
  const ReaderScreen({super.key, required this.storyId});

  final String storyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reader = ref.watch(readerControllerProvider(storyId));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          iconSize: 32,
          tooltip: AppStrings.readerClose,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.go('/map'),
        ),
        title: Text(reader.value?.story.title ?? ''),
      ),
      body: SafeArea(
        child: switch (reader) {
          AsyncData(:final value) => _ReaderBody(
              state: value,
              assetPath: (relative) => ref
                  .read(storyRepositoryProvider)
                  .assetPath(storyId, relative),
              controller: ref.read(readerControllerProvider(storyId).notifier),
              onFinish: () => context.go('/story/$storyId/quiz'),
            ),
          AsyncError(:final error, :final stackTrace) => _error(context, error, stackTrace),
          _ => Center(
              child: Semantics(
                label: AppStrings.readerLoading,
                child: const CircularProgressIndicator(),
              ),
            ),
        },
      ),
    );
  }

  Widget _error(BuildContext context, Object error, StackTrace stackTrace) {
    debugPrint('Cerita $storyId gagal dimuat: $error\n$stackTrace');
    return ErrorView(
      message: AppStrings.errorStoryLoad,
      actionLabel: AppStrings.backToMap,
      onAction: () => context.go('/map'),
    );
  }
}

class _ReaderBody extends StatelessWidget {
  const _ReaderBody({
    required this.state,
    required this.assetPath,
    required this.controller,
    required this.onFinish,
  });

  final ReaderState state;
  final String Function(String relative) assetPath;
  final ReaderController controller;
  final VoidCallback onFinish;

  void _precacheUpcoming(BuildContext context) {
    // Hanya halaman berikutnya, atau semua tujuan cabang.
    for (final page in state.upcomingPages) {
      precacheImage(AssetImage(assetPath(page.image)), context,
          onError: (error, stackTrace) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance
        .addPostFrameCallback((_) => context.mounted ? _precacheUpcoming(context) : null);

    final page = state.page;
    final level = StoryTextLevel.values[state.story.level.index];
    final choice = page.choice;

    final illustration = StoryIllustration(
      key: ValueKey('illustration-${page.id}'),
      assetPath: assetPath(page.image),
    );
    final textPanel = Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              key: ValueKey('text-${page.id}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(page.text,
                      key: const ValueKey('page-text'),
                      style: AppTextStyles.story(level)),
                  if (choice != null) ...[
                    const SizedBox(height: 24),
                    ChoicePanel(choice: choice, onChoose: controller.choose),
                  ],
                  if (page.isEnd) ...[
                    const SizedBox(height: 16),
                    Text(AppStrings.readerTheEnd,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ReaderNavBar(
            canGoBack: state.canGoBack,
            isEnd: page.isEnd,
            showNext: choice == null,
            onBack: controller.back,
            onNext: controller.next,
            onFinish: onFinish,
          ),
        ],
      ),
    );

    return OrientationBuilder(builder: (context, orientation) {
      if (orientation == Orientation.landscape) {
        // Lanskap dan tablet: ilustrasi kiri sekitar 60%, teks kanan.
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 6, child: illustration),
            Expanded(flex: 4, child: textPanel),
          ],
        );
      }
      // Potret: ilustrasi di atas, teks di bawah.
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 5, child: illustration),
          Expanded(flex: 5, child: textPanel),
        ],
      );
    });
  }
}
