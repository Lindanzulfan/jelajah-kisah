import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// AssetBundle yang membaca `assets/stories/...` dari folder fixture test.
/// Dipakai untuk menguji AssetStoryRepository dengan cerita uji, bukan cerita asli.
class FixtureAssetBundle extends CachingAssetBundle {
  FixtureAssetBundle({this.root = 'test/fixtures/stories', this.overrides = const {}});

  final String root;

  /// Isi pengganti per key, misalnya story.json yang sengaja dirusak.
  final Map<String, String> overrides;

  @override
  Future<ByteData> load(String key) async {
    final override = overrides[key];
    if (override != null) {
      return ByteData.sublistView(Uint8List.fromList(override.codeUnits));
    }
    const prefix = 'assets/stories/';
    final file = File('$root/${key.startsWith(prefix) ? key.substring(prefix.length) : key}');
    if (!key.startsWith(prefix) || !file.existsSync()) {
      throw FlutterError('Unable to load asset: "$key".');
    }
    return ByteData.sublistView(file.readAsBytesSync());
  }
}
