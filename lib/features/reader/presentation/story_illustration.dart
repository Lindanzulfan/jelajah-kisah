import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';

/// Rasio ilustrasi pengganti dan rasio sementara sebelum gambar terbaca.
const double kFallbackIllustrationAspect = 4 / 3;

/// Ilustrasi halaman dengan [overlay] (hotspot) yang menempel tepat di area
/// gambar, bukan di ruang kosong di sekitarnya. Gambar yang belum ada
/// diganti ilustrasi pengganti, tidak membuat aplikasi crash.
class StoryIllustration extends StatefulWidget {
  const StoryIllustration({super.key, required this.assetPath, this.overlay});

  final String assetPath;
  final Widget? overlay;

  @override
  State<StoryIllustration> createState() => _StoryIllustrationState();
}

class _StoryIllustrationState extends State<StoryIllustration> {
  ImageStream? _stream;
  late final ImageStreamListener _listener =
      ImageStreamListener(_onImage, onError: _onError);
  double? _aspect;
  bool _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(StoryIllustration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      _aspect = null;
      _failed = false;
      _resolve();
    }
  }

  void _resolve() {
    final stream =
        AssetImage(widget.assetPath).resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  void _onImage(ImageInfo info, bool synchronousCall) {
    final aspect = info.image.width / info.image.height;
    info.dispose();
    if (mounted && aspect != _aspect) setState(() => _aspect = aspect);
  }

  void _onError(Object error, StackTrace? stackTrace) {
    if (mounted && !_failed) setState(() => _failed = true);
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aspect = _failed ? kFallbackIllustrationAspect : (_aspect ?? kFallbackIllustrationAspect);
    return Center(
      child: AspectRatio(
        aspectRatio: aspect,
        child: LayoutBuilder(builder: (context, constraints) {
          // Decode sesuai ukuran tampil supaya hemat memori di HP RAM 2 GB.
          final dpr = MediaQuery.devicePixelRatioOf(context);
          return Stack(fit: StackFit.expand, children: [
            Semantics(
              image: true,
              label: AppStrings.readerIllustration,
              child: _failed
                  ? const _PlaceholderIllustration()
                  : Image.asset(
                      widget.assetPath,
                      key: ValueKey(widget.assetPath),
                      fit: BoxFit.fill,
                      cacheWidth: (constraints.maxWidth * dpr).round(),
                      gaplessPlayback: true,
                      errorBuilder: (context, error, stackTrace) =>
                          const _PlaceholderIllustration(),
                    ),
            ),
            ?widget.overlay,
          ]);
        }),
      ),
    );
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
