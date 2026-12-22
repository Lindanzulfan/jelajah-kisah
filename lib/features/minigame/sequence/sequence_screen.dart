import 'package:flame/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/story.dart';
import 'sequence_game.dart';
import 'sequence_layout.dart';
import 'sequence_rules.dart';

/// Mini-game milik halaman [pageId] cerita [storyId].
final miniGameProvider = FutureProvider.autoDispose
    .family<MiniGame, (String storyId, String pageId)>((ref, key) async {
  final story = await ref.watch(storyRepositoryProvider).loadStory(key.$1);
  return story.miniGames.firstWhere((g) => g.afterPage == key.$2,
      orElse: () => throw StateError('Tidak ada mini-game setelah ${key.$2}'));
}, retry: (retryCount, error) => null);

/// Layar mini-game di `/story/:storyId/minigame/:pageId` (BCA-06). Dibuka
/// dengan `push` dari pembaca. Hasil `true` berarti urutan sudah benar dan
/// pembaca lanjut ke halaman `next`. Tombol tutup kembali ke halaman yang
/// sama tanpa melewatinya.
class SequenceScreen extends ConsumerWidget {
  const SequenceScreen({super.key, required this.storyId, required this.pageId});

  final String storyId;
  final String pageId;

  void _close(BuildContext context) {
    if (context.canPop()) {
      context.pop(false);
    } else {
      context.go('/story/$storyId/read');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(miniGameProvider((storyId, pageId)));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const ValueKey('minigame-close'),
          iconSize: 32,
          tooltip: AppStrings.sequenceClose,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => _close(context),
        ),
        title: const Text(AppStrings.sequenceTitle),
      ),
      body: SafeArea(
        child: switch (game) {
          AsyncData(:final value) => _SequenceBody(storyId: storyId, miniGame: value),
          AsyncError(:final error, :final stackTrace) => () {
              debugPrint('Mini-game $storyId/$pageId gagal dimuat: $error\n$stackTrace');
              return ErrorView(
                message: AppStrings.errorGeneric,
                actionLabel: AppStrings.sequenceClose,
                onAction: () => _close(context),
              );
            }(),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

class _SequenceBody extends ConsumerStatefulWidget {
  const _SequenceBody({required this.storyId, required this.miniGame});

  final String storyId;
  final MiniGame miniGame;

  @override
  ConsumerState<_SequenceBody> createState() => _SequenceBodyState();
}

class _SequenceBodyState extends ConsumerState<_SequenceBody> {
  late final SequenceGame _game;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(storyRepositoryProvider);
    _game = SequenceGame(
      miniGame: widget.miniGame,
      assetPath: (relative) => repo.assetPath(widget.storyId, relative),
      // Tanpa dependensi, karena dipanggil dari initState.
      bundle: context.getInheritedWidgetOfExactType<DefaultAssetBundle>()?.bundle,
      onPlaced: (item, number) => _speak(AppStrings.sequencePlaced(item.label, number)),
      onDone: () {
        setState(() => _done = true);
        _speak(AppStrings.sequenceDone);
      },
    );
    // Perintah dibacakan saat mini-game dibuka.
    WidgetsBinding.instance.addPostFrameCallback((_) => _speak(widget.miniGame.prompt));
  }

  @override
  void dispose() {
    _game.session.dispose();
    super.dispose();
  }

  void _speak(String text) {
    ref.read(speechProvider).speak(text).catchError((Object e) {
      debugPrint('Gagal membacakan "$text": $e');
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
            child: Text(widget.miniGame.prompt,
                key: const ValueKey('minigame-prompt'), style: textTheme.titleLarge),
          ),
          SpeakerButton(
            label: AppStrings.sequenceListen,
            onPressed: () => _speak(widget.miniGame.prompt),
          ),
        ]),
        const SizedBox(height: 8),
        Expanded(
          child: Stack(children: [
            Positioned.fill(child: GameWidget(game: _game)),
            Positioned.fill(child: _targetLayer()),
          ]),
        ),
        if (_done) ...[
          const SizedBox(height: 8),
          Text(AppStrings.sequenceDone,
              key: const ValueKey('minigame-done'),
              textAlign: TextAlign.center,
              style: textTheme.titleLarge),
          const SizedBox(height: 8),
          FilledButton.icon(
            key: const ValueKey('minigame-continue'),
            onPressed: () => context.pop(true),
            icon: const Icon(Icons.arrow_forward_rounded, size: 32),
            label: const Text(AppStrings.sequenceContinue),
          ),
        ],
      ]),
    );
  }

  /// Area ketuk dan label Semantics tepat di atas setiap kartu yang belum
  /// ditempatkan. Letaknya dihitung dengan [SequenceLayout] yang sama dengan
  /// game, dari ukuran area yang sama.
  Widget _targetLayer() {
    return LayoutBuilder(builder: (context, constraints) {
      final layout = SequenceLayout.of(constraints.biggest, _game.order.length);
      return ValueListenableBuilder<SequenceSession>(
        valueListenable: _game.session,
        builder: (context, session, _) => Stack(children: [
          for (var i = 0; i < _game.order.length; i++)
            if (!session.isPlaced(_game.order[i]))
              Positioned.fromRect(
                rect: layout.homes[i],
                child: _target(_game.order[i], hinted: session.hintId == _game.order[i]),
              ),
        ]),
      );
    });
  }

  Widget _target(String id, {required bool hinted}) {
    final label = widget.miniGame.items.firstWhere((it) => it.id == id).label;
    return Semantics(
      button: true,
      label: hinted ? '$label. ${AppStrings.sequenceHint}' : label,
      excludeSemantics: true,
      child: GestureDetector(
        key: ValueKey('sequence-card-$id'),
        behavior: HitTestBehavior.opaque,
        onTap: () => _game.tapCard(id),
      ),
    );
  }
}