import 'package:flutter/foundation.dart';
import 'package:jelajah_kisah/features/reader/domain/sound_player.dart';
import 'package:jelajah_kisah/features/reader/presentation/hotspot_animation.dart';
import 'package:material_ui/material_ui.dart';

/// Pemutar suara palsu: mencatat path yang diputar.
class FakeSoundPlayer implements SoundPlayer {
  final List<String> played = [];

  @override
  Future<void> play(String assetPath) async => played.add(assetPath);

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}
}

/// Pengganti animasi Rive di test (Rive butuh library native). Mencatat
/// animasi yang dibangun dan trigger yang dipicu.
class FakeHotspotAnimations {
  final List<String> built = [];
  final List<String> fired = [];

  HotspotAnimationBuilder get builder =>
      ({required assetPath, required stateMachine, required trigger, required taps}) {
        built.add(assetPath);
        return _FakeAnimation(
          onFire: () => fired.add('$assetPath#$stateMachine/$trigger'),
          taps: taps,
        );
      };
}

class _FakeAnimation extends StatefulWidget {
  const _FakeAnimation({required this.onFire, required this.taps});

  final VoidCallback onFire;
  final ValueListenable<int> taps;

  @override
  State<_FakeAnimation> createState() => _FakeAnimationState();
}

class _FakeAnimationState extends State<_FakeAnimation> {
  @override
  void initState() {
    super.initState();
    widget.taps.addListener(widget.onFire);
  }

  @override
  void dispose() {
    widget.taps.removeListener(widget.onFire);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
