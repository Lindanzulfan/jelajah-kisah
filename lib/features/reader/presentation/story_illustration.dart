import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Rasio ilustrasi pengganti dan rasio sementara sebelum gambar terbaca.
const double kFallbackIllustrationAspect = 4 / 3;

/// Gambar ilustrasi yang di-decode selebar area ilustrasi, bukan ukuran
/// aslinya, supaya hemat memori di HP RAM 2 GB. Tampilan, pembacaan rasio,
/// dan precache halaman berikutnya memakai provider yang sama, jadi gambar
/// hanya di-decode sekali.
///
/// [ExactAssetImage]: aset cerita tidak punya varian resolusi, jadi tidak
/// perlu membaca AssetManifest.
ImageProvider illustrationImage(String assetPath, double slotWidth, double dpr,
        {AssetBundle? bundle}) =>
    ResizeImage(ExactAssetImage(assetPath, bundle: bundle),
        width: (slotWidth * dpr).round().clamp(1, 4096), allowUpscaling: false);

/// Ilustrasi halaman dengan [overlay] (hotspot) yang menempel tepat di area
/// gambar, bukan di ruang kosong di sekitarnya. Gambar yang belum ada
/// diganti ilustrasi pengganti, tidak membuat aplikasi crash.
class StoryIllustration extends StatefulWidget {
  const StoryIllustration({
    super.key,
    required this.assetPath,
    this.overlay,
    this.upcoming = const [],
  });

  final String assetPath;
  final Widget? overlay;

  /// Gambar halaman yang mungkin dibuka berikutnya. Di-precache dengan
  /// ukuran yang sama, karena area ilustrasinya sama.
  final List<String> upcoming;

  @override
  State<StoryIllustration> createState() => _StoryIllustrationState();
}

class _StoryIllustrationState extends State<StoryIllustration> {
  ImageStream? _stream;
  late final ImageStreamListener _listener =
      ImageStreamListener(_onImage, onError: _onError);
  ImageProvider? _provider;
  double? _aspect;
  bool _failed = false;
  Object? _precached;

  @override
  void didUpdateWidget(StoryIllustration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      _aspect = null;
      _failed = false;
      _provider = null;
    }
  }

  /// Dipanggil dari builder. Jika gambar sudah ada di cache, listener
  /// terpanggil langsung ([synchronousCall]) sebelum rasio dibaca.
  void _resolve(ImageProvider provider) {
    if (provider == _provider) return;
    _provider = provider;
    final stream = provider.resolve(createLocalImageConfiguration(context));
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  void _onImage(ImageInfo info, bool synchronousCall) {
    final aspect = info.image.width / info.image.height;
    info.dispose();
    if (synchronousCall) {
      _aspect = aspect;
    } else if (mounted && aspect != _aspect) {
      setState(() => _aspect = aspect);
    }
  }

  void _onError(Object error, StackTrace? stackTrace) {
    if (mounted && !_failed) setState(() => _failed = true);
  }

  void _precacheUpcoming(double slotWidth, double dpr, AssetBundle bundle) {
    // Daftar baru dibuat di setiap build, jadi bandingkan isinya.
    final key = (widget.upcoming.join('|'), slotWidth, dpr);
    if (widget.upcoming.isEmpty || key == _precached) return;
    _precached = key;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (final path in widget.upcoming) {
        precacheImage(illustrationImage(path, slotWidth, dpr, bundle: bundle), context,
            onError: (error, stackTrace) {});
      }
    });
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, slot) {
      final dpr = MediaQuery.devicePixelRatioOf(context);
      final bundle = DefaultAssetBundle.of(context);
      final slotWidth =
          slot.maxWidth.isFinite ? slot.maxWidth : MediaQuery.sizeOf(context).width;
      final image = illustrationImage(widget.assetPath, slotWidth, dpr, bundle: bundle);
      _resolve(image);
      _precacheUpcoming(slotWidth, dpr, bundle);
      final aspect =
          _failed ? kFallbackIllustrationAspect : (_aspect ?? kFallbackIllustrationAspect);
      return Center(
        child: AspectRatio(
          aspectRatio: aspect,
          child: Stack(fit: StackFit.expand, children: [
            Semantics(
              image: true,
              label: AppStrings.readerIllustration,
              child: _failed
                  ? const _PlaceholderIllustration()
                  : Image(
                      key: ValueKey(widget.assetPath),
                      image: image,
                      fit: BoxFit.fill,
                      gaplessPlayback: true,
                      errorBuilder: (context, error, stackTrace) =>
                          const _PlaceholderIllustration(),
                    ),
            ),
            ?widget.overlay,
          ]),
        ),
      );
    });
  }
}

class _PlaceholderIllustration extends StatelessWidget {
  const _PlaceholderIllustration();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.primaryContainer,
      child: Center(
        child: Icon(Icons.image_rounded, size: 96, color: scheme.primary),
      ),
    );
  }
}
