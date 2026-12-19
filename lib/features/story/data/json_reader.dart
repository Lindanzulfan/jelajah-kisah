// Pembaca JSON yang mencatat masalah beserta path field-nya. Dart murni.

import '../domain/story_issue.dart';

/// Membaca field JSON satu per satu. Field yang hilang atau salah tipe dicatat
/// di [issues] dan menghasilkan null, sehingga parsing bisa lanjut dan semua
/// masalah dilaporkan sekaligus.
class JsonReader {
  JsonReader({required this.storyId, required this.file});

  final String storyId;
  final String file;
  final List<StoryIssue> issues = [];

  static String join(String parent, String key) =>
      parent.isEmpty ? key : '$parent.$key';

  void error(String path, String message, {int? rule}) {
    issues.add(StoryIssue(
      storyId: storyId,
      file: file,
      path: path,
      message: message,
      rule: rule,
    ));
  }

  Object? _field(
    Map<String, dynamic> json,
    String key,
    String parent, {
    required bool required,
  }) {
    final value = json[key];
    if (value == null && required) {
      error(join(parent, key), 'wajib ada');
    }
    return value;
  }

  Map<String, dynamic>? asMap(Object? value, String path) {
    if (value is Map<String, dynamic>) return value;
    error(path, 'harus berupa objek');
    return null;
  }

  String? string(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    if (value is String) {
      if (required && value.trim().isEmpty) {
        error(join(parent, key), 'tidak boleh kosong');
        return null;
      }
      return value;
    }
    error(join(parent, key), 'harus berupa teks');
    return null;
  }

  int? integer(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    if (value is int) return value;
    if (value is double && value == value.roundToDouble()) return value.toInt();
    error(join(parent, key), 'harus berupa bilangan bulat');
    return null;
  }

  double? number(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    if (value is num) return value.toDouble();
    error(join(parent, key), 'harus berupa angka');
    return null;
  }

  bool? boolean(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    if (value is bool) return value;
    error(join(parent, key), 'harus berupa true atau false');
    return null;
  }

  List<Object?>? list(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    if (value is List) return value.cast<Object?>();
    error(join(parent, key), 'harus berupa daftar');
    return null;
  }

  Map<String, dynamic>? object(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final value = _field(json, key, parent, required: required);
    if (value == null) return null;
    return asMap(value, join(parent, key));
  }

  /// Daftar teks, misalnya `options` atau `correctOrder`.
  List<String>? strings(
    Map<String, dynamic> json,
    String key,
    String parent, {
    bool required = true,
  }) {
    final raw = list(json, key, parent, required: required);
    if (raw == null) return null;
    final result = <String>[];
    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      if (item is String) {
        result.add(item);
      } else {
        error('${join(parent, key)}[$i]', 'harus berupa teks');
      }
    }
    return result;
  }
}
