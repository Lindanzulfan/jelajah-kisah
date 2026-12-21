import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/layout/window_size.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../reader/data/drift_progress_repository.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../../story/data/story_providers.dart';
import '../../story/domain/catalog.dart';
import '../../story/domain/story_status.dart';
import 'province_pin.dart';

/// Rasio lebar : tinggi gambar peta Indonesia.
const double kMapAspect = 2.5;

/// Tab Peta (BRD-01): pin provinsi yang punya cerita. Pin berubah setelah
/// anak menyelesaikan cerita pertama di provinsi itu. Tidak ada yang dikunci
/// (D-005).
class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final progress = ref.watch(profileProgressProvider).value ?? const [];
    return switch (catalog) {
      AsyncData(:final value) => _body(context, ref, value,
          completedProvinceIds(value, progress)),
      AsyncError(:final error, :final stackTrace) => () {
          debugPrint('Katalog gagal dimuat: $error\n$stackTrace');
          return ErrorView(
            message: AppStrings.errorGeneric,
            actionLabel: AppStrings.retry,
            onAction: () => ref.invalidate(catalogProvider),
          );
        }(),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }

  Widget _body(BuildContext context, WidgetRef ref, Catalog catalog, Set<String> done) {
    final text = Theme.of(context).textTheme;
    final provinces = [
      for (final p in catalog.provinces)
        if (catalog.stories.any((s) => s.provinceId == p.id)) p,
    ];
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
        child: Row(children: [
          Expanded(
            child: Text(provinces.isEmpty ? AppStrings.mapEmpty : AppStrings.mapIntro,
                style: text.titleMedium),
          ),
          SpeakerButton(
            onPressed: () => ref.read(speechProvider).speak(
                provinces.isEmpty ? AppStrings.mapEmpty : AppStrings.mapIntro),
          ),
        ]),
      ),
      Expanded(
        child: LayoutBuilder(builder: (context, c) {
          final compact = windowSizeOf(context) == WindowSize.compact;
          // HP: peta setinggi layar dan bisa digeser serta dicubit.
          // Tablet: seluruh peta muat dalam satu layar.
          final fitWidth = c.maxWidth, fitHeight = c.maxWidth / kMapAspect;
          final Size size = compact
              ? Size(c.maxHeight * kMapAspect, c.maxHeight)
              : (fitHeight <= c.maxHeight
                  ? Size(fitWidth, fitHeight)
                  : Size(c.maxHeight * kMapAspect, c.maxHeight));
          final map = _MapCanvas(
            size: size,
            provinces: provinces,
            done: done,
            onTap: (p) => context.push('/province/${p.id}'),
          );
          if (!compact) return Center(child: map);
          return _PannableMap(
            key: const ValueKey('map-viewer'),
            viewport: c.biggest,
            mapSize: size,
            child: map,
          );
        }),
      ),
    ]);
  }
}

/// Peta di HP: bisa digeser dan dicubit, dibuka dalam posisi di tengah.
class _PannableMap extends StatefulWidget {
  const _PannableMap({
    super.key,
    required this.viewport,
    required this.mapSize,
    required this.child,
  });

  final Size viewport;
  final Size mapSize;
  final Widget child;

  @override
  State<_PannableMap> createState() => _PannableMapState();
}

class _PannableMapState extends State<_PannableMap> {
  late final TransformationController _controller = TransformationController(
    Matrix4.translationValues(
        -((widget.mapSize.width - widget.viewport.width) / 2).clamp(0.0, double.infinity),
        0,
        0),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      transformationController: _controller,
      constrained: false,
      minScale: 1,
      maxScale: 3,
      child: widget.child,
    );
  }
}

class _MapCanvas extends StatelessWidget {
  const _MapCanvas({
    required this.size,
    required this.provinces,
    required this.done,
    required this.onTap,
  });

  final Size size;
  final List<Province> provinces;
  final Set<String> done;
  final void Function(Province) onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return SizedBox.fromSize(
      size: size,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned.fill(
          child: Semantics(
            image: true,
            label: AppStrings.mapIllustration,
            child: Image.asset(
              'assets/map/peta-indonesia.webp',
              fit: BoxFit.fill,
              cacheWidth: (size.width * dpr).round(),
              // Gambar peta belum ada: laut polos sebagai pengganti.
              errorBuilder: (context, error, stackTrace) =>
                  ColoredBox(color: scheme.primaryContainer),
            ),
          ),
        ),
        for (final p in provinces)
          Positioned(
            // Titik pin (tengah lingkaran) tepat di mapX, mapY.
            left: (p.mapX * size.width - ProvincePin.width / 2)
                .clamp(0, size.width - ProvincePin.width),
            top: (p.mapY * size.height - 28).clamp(0, size.height - 56),
            child: ProvincePin(
              key: ValueKey('province-${p.id}'),
              name: p.name,
              done: done.contains(p.id),
              onTap: () => onTap(p),
            ),
          ),
      ]),
    );
  }
}
