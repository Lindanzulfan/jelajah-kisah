// Bahan untuk aturan 11 dan 12 (docs/04-format-cerita.md bagian 5).
// Dart murni: fungsi di sini hanya menyusun daftar, pengecekan file
// dilakukan tool/validate_stories.dart.

import '../domain/catalog.dart';
import '../domain/story.dart';
import '../domain/story_issue.dart';

/// Satu file yang dirujuk cerita, relatif terhadap folder cerita.
class FileReference {
  const FileReference({
    required this.file,
    required this.path,
    required this.relativePath,
  });

  final String file;
  final String path;
  final String relativePath;
}

/// Aturan 11: semua gambar, audio, dan file Rive yang dirujuk cerita.
List<FileReference> referencedFiles(Story story, CatalogStory entry) {
  final refs = <FileReference>[];
  void add(String path, String? relative, {String file = 'story.json'}) {
    if (relative == null) return;
    refs.add(FileReference(file: file, path: path, relativePath: relative));
  }

  add('stories.${entry.id}.cover', entry.cover, file: 'index.json');
  add('characterCard.image', story.characterCard.image);
  for (final d in story.dictionary.values) {
    add('dictionary.${d.key}.image', d.image);
    add('dictionary.${d.key}.audio', d.audio);
  }
  for (final page in story.pages.values) {
    final path = 'pages.${page.id}';
    add('$path.image', page.image);
    add('$path.audio', page.audio);
    for (var i = 0; i < page.hotspots.length; i++) {
      add('$path.hotspots[$i].rive', page.hotspots[i].rive);
      add('$path.hotspots[$i].sound', page.hotspots[i].sound);
    }
  }
  for (var i = 0; i < story.miniGames.length; i++) {
    final items = story.miniGames[i].items;
    for (var j = 0; j < items.length; j++) {
      add('minigames[$i].params.items[$j].image', items[j].image);
    }
  }
  return refs;
}

/// Aturan 11: masalah untuk file yang tidak ada. [exists] menerima path
/// relatif terhadap folder cerita.
List<StoryIssue> missingFiles(
  Story story,
  CatalogStory entry,
  bool Function(String relativePath) exists,
) {
  return [
    for (final ref in referencedFiles(story, entry))
      if (!exists(ref.relativePath))
        StoryIssue(
          storyId: entry.id,
          file: ref.file,
          path: ref.path,
          message: 'file "${ref.relativePath}" tidak ada',
          rule: 11,
        ),
  ];
}

/// Mengambil daftar `flutter: assets:` dari isi pubspec.yaml. Parser sederhana
/// supaya tool tidak butuh package tambahan.
List<String> parsePubspecAssets(String pubspec) {
  final result = <String>[];
  var inFlutter = false;
  var inAssets = false;
  int? assetsIndent;
  for (final rawLine in pubspec.split('\n')) {
    final line = rawLine.replaceAll('\r', '');
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    final indent = line.length - line.trimLeft().length;
    if (indent == 0) {
      inFlutter = trimmed == 'flutter:';
      inAssets = false;
      continue;
    }
    if (!inFlutter) continue;
    if (trimmed == 'assets:') {
      inAssets = true;
      assetsIndent = indent;
      continue;
    }
    if (inAssets) {
      if (indent <= assetsIndent! && !trimmed.startsWith('-')) {
        inAssets = false;
        continue;
      }
      if (trimmed.startsWith('-')) {
        var entry = trimmed.substring(1).trim();
        if (entry.startsWith('"') || entry.startsWith("'")) {
          entry = entry.substring(1, entry.length - 1);
        }
        result.add(entry);
      }
    }
  }
  return result;
}

/// Aturan 12: setiap folder cerita (termasuk subfolder) terdaftar di
/// pubspec.yaml. [folders] berupa path seperti `assets/stories/timun-mas/img/`.
List<StoryIssue> unregisteredFolders(
  String storyId,
  List<String> folders,
  List<String> registered,
) {
  String norm(String p) {
    final s = p.replaceAll('\\', '/');
    return s.endsWith('/') ? s : '$s/';
  }

  final registeredSet = registered.map(norm).toSet();
  return [
    for (final folder in folders)
      if (!registeredSet.contains(norm(folder)))
        StoryIssue(
          storyId: storyId,
          file: 'pubspec.yaml',
          path: 'flutter.assets',
          message: 'folder "${norm(folder)}" belum terdaftar',
          rule: 12,
        ),
  ];
}
