// Pengaturan baca (BCA-02, BCA-07). Dart murni.

/// BCA-02: Dibacakan (narasi otomatis) atau Baca sendiri (narasi mati).
enum ReadingMode { readAloud, selfRead }

/// BCA-07: tiga tingkat ukuran huruf, dikali ukuran dasar per jenjang.
enum FontScaleLevel {
  normal(1.0),
  large(1.2),
  larger(1.4);

  const FontScaleLevel(this.factor);
  final double factor;
}

/// BCA-07: kecepatan narasi. Pemetaan ke skala tiap engine ada di
/// `data/narration/narration_speed.dart`.
enum NarrationSpeed {
  slow(0.75),
  normal(1.0),
  fast(1.25);

  const NarrationSpeed(this.multiplier);
  final double multiplier;
}

class ReaderSettings {
  const ReaderSettings({
    this.mode = ReadingMode.readAloud,
    this.fontScale = FontScaleLevel.normal,
    this.speed = NarrationSpeed.normal,
  });

  final ReadingMode mode;
  final FontScaleLevel fontScale;
  final NarrationSpeed speed;

  ReaderSettings copyWith({
    ReadingMode? mode,
    FontScaleLevel? fontScale,
    NarrationSpeed? speed,
  }) =>
      ReaderSettings(
        mode: mode ?? this.mode,
        fontScale: fontScale ?? this.fontScale,
        speed: speed ?? this.speed,
      );

  @override
  bool operator ==(Object other) =>
      other is ReaderSettings &&
      other.mode == mode &&
      other.fontScale == fontScale &&
      other.speed == speed;

  @override
  int get hashCode => Object.hash(mode, fontScale, speed);
}
