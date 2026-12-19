import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../domain/sound_player.dart';

/// [SoundPlayer] dengan `just_audio`. Pemutar terpisah dari narasi, supaya
/// suara hotspot tidak menghentikan narasi halaman.
class JustAudioSoundPlayer implements SoundPlayer {
  JustAudioSoundPlayer({AudioPlayer? player}) : _player = player ?? AudioPlayer();

  final AudioPlayer _player;

  @override
  Future<void> play(String assetPath) async {
    try {
      await _player.stop();
      await _player.setAsset(assetPath);
      await _player.play();
    } catch (e) {
      debugPrint('Suara $assetPath gagal diputar: $e');
    }
  }

  @override
  Future<void> stop() => _player.stop();

  @override
  Future<void> dispose() => _player.dispose();
}

final soundPlayerProvider = Provider<SoundPlayer>((ref) {
  final player = JustAudioSoundPlayer();
  ref.onDispose(player.dispose);
  return player;
});
