import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

import '../../story/domain/story.dart';
import 'sequence_components.dart';
import 'sequence_layout.dart';
import 'sequence_rules.dart';


/// Mini-game urutkan kejadian (BCA-06). Flame hanya menggambar dan
/// menganimasikan kartu; ketukan datang dari lapisan widget lewat [tapCard],
/// supaya setiap kartu punya label Semantics. Lapisan itu menghitung letak
/// kartu dengan [SequenceLayout] yang sama.
///
/// Mesin game berhenti saat tidak ada animasi, supaya HP RAM 2 GB tidak
/// menggambar ulang 60 kali per detik untuk layar yang diam.
class SequenceGame extends FlameGame {
  SequenceGame({
    required this.miniGame,
    required this.assetPath,
    required this.onPlaced,
    required this.onDone,
    AssetBundle? bundle,
    Random? random,
  })  : _bundle = bundle ?? rootBundle,
        session = ValueNotifier(SequenceSession(miniGame.correctOrder)),
        order = List.unmodifiable(
            shuffledOrder(miniGame.correctOrder, random ?? Random()));

  final MiniGame miniGame;
  final String Function(String relative) assetPath;
  final void Function(SequenceItem item, int number) onPlaced;
  final VoidCallback onDone;
  final AssetBundle _bundle;

  /// Berubah hanya saat kartu diketuk, tidak pernah di tengah build.
  final ValueNotifier<SequenceSession> session;

  /// Urutan acak kartu di bagian bawah.
  final List<String> order;
  final Map<String, SequenceCard> _cards = {};
  final List<SequenceSlot> _slots = [];
  SequenceLayout? _layout;

  SequenceSession get _session => session.value;

  @override
  Color backgroundColor() => const Color(0x00000000);

  @override
  Future<void> onLoad() async {
    for (var i = 0; i < miniGame.correctOrder.length; i++) {
      final slot = SequenceSlot(number: i + 1);
      _slots.add(slot);
      add(slot);
    }
    for (final id in order) {
      final item = miniGame.items.firstWhere((it) => it.id == id);
      final card = SequenceCard(id: id, label: item.label, sprite: await _sprite(item));
      _cards[id] = card;
      add(card);
    }
    _applyLayout();
  }

  Future<Sprite?> _sprite(SequenceItem item) async {
    final image = item.image;
    if (image == null) return null;
    // Dimuat langsung dari asset bundle, bukan lewat cache gambar Flame:
    // cache Flame menyimpan future yang gagal, dan errornya lolos dari
    // try/catch saat gambar belum ada.
    try {
      final data = await _bundle.load(assetPath(image));
      final decoded = await decodeImageFromList(data.buffer.asUint8List());
      return Sprite(decoded);
    } catch (e) {
      // Gambar yang belum ada diganti label saja, tanpa crash.
      debugPrint('Gambar mini-game ${item.id} tidak bisa dimuat: $e');
      return null;
    }
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (isLoaded) _applyLayout();
  }

  void _applyLayout() {
    final layout = _layout = SequenceLayout.of(Size(size.x, size.y), order.length);
    final cardSize = Vector2(layout.cardSize.width, layout.cardSize.height);
    for (var i = 0; i < _slots.length; i++) {
      _slots[i]
        ..size = cardSize
        ..position = Vector2(layout.slots[i].left, layout.slots[i].top);
    }
    for (var i = 0; i < order.length; i++) {
      final card = _cards[order[i]]!;
      final target = _session.isPlaced(card.id)
          ? layout.slots[_session.correctOrder.indexOf(card.id)]
          : layout.homes[i];
      card
        ..size = cardSize
        ..position = Vector2(target.center.dx, target.center.dy);
    }
    _wake();
  }

  /// Anak mengetuk kartu [id].
  void tapCard(String id) {
    final card = _cards[id];
    final layout = _layout;
    if (card == null || layout == null) return;
    final (next, outcome) = _session.tap(id);
    final hadHint = _session.hintId;
    session.value = next;
    switch (outcome) {
      case SequenceOutcome.placed || SequenceOutcome.done:
        final number = next.placedCount;
        final slot = layout.slots[number - 1];
        card
          ..placed = true
          ..moveTo(Vector2(slot.center.dx, slot.center.dy));
        onPlaced(miniGame.items.firstWhere((it) => it.id == id), number);
        if (outcome == SequenceOutcome.done) onDone();
      case SequenceOutcome.wrong:
        card.shake();
      case SequenceOutcome.ignored:
        return;
    }
    for (final c in _cards.values) {
      c.hinted = c.id == _session.hintId;
    }
    final hint = _session.hintId;
    if (hint != null && hint != hadHint) _cards[hint]!.pulse();
    _wake();
  }

  void _wake() {
    if (paused) resumeEngine();
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isLoaded && !descendants().any((c) => c is Effect)) pauseEngine();
  }
}
