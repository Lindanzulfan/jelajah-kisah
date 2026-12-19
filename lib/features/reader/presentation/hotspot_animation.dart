import 'package:flutter/foundation.dart' hide Factory;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rive/rive.dart';

/// Membuat widget animasi untuk satu hotspot. Setiap kali [taps] berubah,
/// `trigger` di state machine dipicu (BCA-04). Lewat provider supaya test
/// bisa menggantinya, karena Rive butuh library native.
typedef HotspotAnimationBuilder = Widget Function({
  required String assetPath,
  required String stateMachine,
  required String trigger,
  required ValueListenable<int> taps,
});

final hotspotAnimationBuilderProvider = Provider<HotspotAnimationBuilder>(
  (ref) => ({required assetPath, required stateMachine, required trigger, required taps}) =>
      RiveHotspotAnimation(
        key: ValueKey(assetPath),
        assetPath: assetPath,
        stateMachine: stateMachine,
        trigger: trigger,
        taps: taps,
      ),
);

class RiveHotspotAnimation extends StatefulWidget {
  const RiveHotspotAnimation({
    super.key,
    required this.assetPath,
    required this.stateMachine,
    required this.trigger,
    required this.taps,
  });

  final String assetPath;
  final String stateMachine;
  final String trigger;
  final ValueListenable<int> taps;

  @override
  State<RiveHotspotAnimation> createState() => _RiveHotspotAnimationState();
}

class _RiveHotspotAnimationState extends State<RiveHotspotAnimation> {
  // Dibuat sekali, supaya RiveWidgetBuilder tidak memuat ulang file setiap
  // kali widget ini dibangun ulang.
  late final StateMachineSelector _selector =
      StateMachineSelector.byName(widget.stateMachine);
  FileLoader? _loader;
  RiveWidgetController? _controller;
  ViewModelInstance? _viewModel;

  @override
  void initState() {
    super.initState();
    widget.taps.addListener(_fire);
    _load();
  }

  /// File dimuat di sini dengan penanganan error, karena loader bawaan Rive
  /// melempar error yang tidak tertangkap jika file tidak ada.
  Future<void> _load() async {
    try {
      // Renderer Flutter dipakai supaya sama di Android 8–9 (OpenGL) dan
      // Android 10 ke atas.
      final file = await File.asset(widget.assetPath, riveFactory: Factory.flutter);
      if (file == null) throw StateError('file kosong');
      if (!mounted) {
        file.dispose();
        return;
      }
      setState(() =>
          _loader = FileLoader.fromFile(file, riveFactory: Factory.flutter));
    } catch (e) {
      debugPrint('Animasi ${widget.assetPath} gagal dimuat: $e');
    }
  }

  @override
  void dispose() {
    widget.taps.removeListener(_fire);
    _loader?.dispose();
    super.dispose();
  }

  void _onLoaded(RiveLoaded state) {
    _controller = state.controller;
    // File Rive baru memakai data binding. File tanpa view model tetap
    // didukung lewat input state machine.
    try {
      _viewModel = state.controller.dataBind(DataBind.auto());
    } catch (_) {
      _viewModel = null;
    }
  }

  void _fire() {
    final controller = _controller;
    if (controller == null) return; // animasi belum atau gagal dimuat
    final property = _viewModel?.trigger(widget.trigger);
    if (property != null) {
      property.trigger();
      return;
    }
    // Format cerita menyebut nama trigger state machine (docs/04-format-cerita.md).
    // ignore: deprecated_member_use
    final input = controller.stateMachine.trigger(widget.trigger);
    if (input == null) {
      debugPrint('Trigger "${widget.trigger}" tidak ada di ${widget.assetPath}');
      return;
    }
    input.fire();
  }

  @override
  Widget build(BuildContext context) {
    final loader = _loader;
    if (loader == null) return const SizedBox.shrink();
    return RiveWidgetBuilder(
      fileLoader: loader,
      stateMachineSelector: _selector,
      onLoaded: _onLoaded,
      onFailed: (error, stackTrace) =>
          debugPrint('Animasi ${widget.assetPath} gagal dimuat: $error'),
      builder: (context, state) => switch (state) {
        RiveLoaded(:final controller) => RiveWidget(
            controller: controller,
            fit: Fit.contain,
            // Ketukan ditangani lapisan hotspot di atasnya.
            hitTestBehavior: RiveHitTestBehavior.none,
          ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
