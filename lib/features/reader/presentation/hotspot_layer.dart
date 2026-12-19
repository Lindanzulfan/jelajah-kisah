import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../story/domain/story.dart';
import 'hotspot_animation.dart';

/// Area sentuh minimum (docs: ui-anak.instructions.md).
const double kMinTouchTarget = 48;

/// Paling banyak 2 animasi Rive aktif per halaman (reader.instructions.md).
const int kMaxRiveAnimationsPerPage = 2;

/// Kotak sentuh hotspot di dalam ilustrasi berukuran [size]. Koordinat
/// pecahan 0–1 diubah ke piksel, lalu diperbesar sampai minimal 48 dp
/// tanpa keluar dari ilustrasi.
Rect hotspotTouchRect(Hotspot h, Size size) {
  final rect = Rect.fromLTWH(
      h.x * size.width, h.y * size.height, h.w * size.width, h.h * size.height);
  final w = math.min(math.max(rect.width, kMinTouchTarget), size.width);
  final hh = math.min(math.max(rect.height, kMinTouchTarget), size.height);
  final left = (rect.center.dx - w / 2).clamp(0.0, size.width - w);
  final top = (rect.center.dy - hh / 2).clamp(0.0, size.height - hh);
  return Rect.fromLTWH(left, top, w, hh);
}

/// Hotspot di atas ilustrasi (BCA-04). Ketukan memicu `trigger` di state
/// machine Rive dan/atau memutar `sound`.
class HotspotLayer extends ConsumerStatefulWidget {
  const HotspotLayer({
    super.key,
    required this.hotspots,
    required this.assetPath,
    required this.onSound,
  });

  final List<Hotspot> hotspots;
  final String Function(String relative) assetPath;
  final ValueChanged<String> onSound;

  @override
  ConsumerState<HotspotLayer> createState() => _HotspotLayerState();
}

class _HotspotLayerState extends ConsumerState<HotspotLayer> {
  late List<ValueNotifier<int>> _taps = _createTaps();

  List<ValueNotifier<int>> _createTaps() =>
      [for (final _ in widget.hotspots) ValueNotifier(0)];

  @override
  void didUpdateWidget(HotspotLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.hotspots, widget.hotspots)) {
      for (final t in _taps) {
        t.dispose();
      }
      _taps = _createTaps();
    }
  }

  @override
  void dispose() {
    for (final t in _taps) {
      t.dispose();
    }
    super.dispose();
  }

  /// Indeks hotspot yang animasinya dijalankan: 2 hotspot Rive pertama.
  Set<int> _animatedIndices() {
    final result = <int>{};
    for (var i = 0; i < widget.hotspots.length; i++) {
      final h = widget.hotspots[i];
      if (h.rive != null && h.stateMachine != null && h.trigger != null) {
        if (result.length == kMaxRiveAnimationsPerPage) break;
        result.add(i);
      }
    }
    return result;
  }

  void _onTap(int index, bool animated) {
    final h = widget.hotspots[index];
    if (animated) _taps[index].value++;
    final sound = h.sound;
    if (sound != null) widget.onSound(widget.assetPath(sound));
  }

  @override
  Widget build(BuildContext context) {
    final animated = _animatedIndices();
    final buildAnimation = ref.watch(hotspotAnimationBuilderProvider);
    return LayoutBuilder(builder: (context, constraints) {
      final size = constraints.biggest;
      return Stack(children: [
        for (var i = 0; i < widget.hotspots.length; i++)
          Positioned.fromRect(
            rect: hotspotTouchRect(widget.hotspots[i], size),
            child: _HotspotArea(
              key: ValueKey('hotspot-$i'),
              animation: animated.contains(i)
                  ? buildAnimation(
                      assetPath: widget.assetPath(widget.hotspots[i].rive!),
                      stateMachine: widget.hotspots[i].stateMachine!,
                      trigger: widget.hotspots[i].trigger!,
                      taps: _taps[i],
                    )
                  : null,
              onTap: () => _onTap(i, animated.contains(i)),
            ),
          ),
      ]);
    });
  }
}

class _HotspotArea extends StatelessWidget {
  const _HotspotArea({super.key, required this.onTap, this.animation});

  final VoidCallback onTap;
  final Widget? animation;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: AppStrings.hotspotLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(fit: StackFit.expand, children: [
          ?animation,
          // Penanda kecil supaya anak tahu bagian ini bisa disentuh.
          Align(
            alignment: Alignment.topRight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surface.withValues(alpha: 0.85),
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(Icons.touch_app_rounded,
                    size: 20, color: scheme.primary),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
