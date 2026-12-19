import '../../domain/reader_settings.dart';

// BCA-07: satu-satunya tempat pemetaan kecepatan ke skala tiap engine.

/// `just_audio` memakai pengali langsung: 1.0 = kecepatan rekaman.
double audioSpeedFor(NarrationSpeed speed) => speed.multiplier;

/// `flutter_tts` memetakan 0.5 ke kecepatan normal Android (1.0), jadi
/// 0,75x / 1x / 1,25x menjadi 0.375 / 0.5 / 0.625.
double ttsRateFor(NarrationSpeed speed) => 0.5 * speed.multiplier;
