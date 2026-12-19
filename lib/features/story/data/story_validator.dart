// Validator cerita. Dart murni.
// Aturan 1–10 dan 13 dari docs/04-format-cerita.md bagian 5 ada di sini.
// Aturan 11 dan 12 butuh akses file: daftar file dan folder disusun oleh
// story_asset_rules.dart, lalu dicek oleh tool/validate_stories.dart.

import '../domain/catalog.dart';
import '../domain/quiz.dart';
import '../domain/story.dart';
import '../domain/story_issue.dart';

const int kSchemaVersion = 1;

/// Aturan 1: `schemaVersion` dikenal aplikasi.
StoryIssue? checkSchemaVersion(int version, String storyId, String file) {
  if (version == kSchemaVersion) return null;
  return StoryIssue(
    storyId: storyId,
    file: file,
    path: 'schemaVersion',
    message: 'versi $version tidak dikenal, harus $kSchemaVersion',
    rule: 1,
  );
}

bool _inUnit(double v) => v >= 0 && v <= 1;

/// Pemeriksaan index.json: id unik, provinsi ada, pin peta 0–1,
/// folder cerita bernama sama dengan id.
List<StoryIssue> validateCatalog(Catalog catalog) {
  final issues = <StoryIssue>[];
  void add(String path, String message) => issues.add(
      StoryIssue(storyId: '', file: 'index.json', path: path, message: message));

  final provinceIds = <String>{};
  for (var i = 0; i < catalog.provinces.length; i++) {
    final p = catalog.provinces[i];
    if (!provinceIds.add(p.id)) add('provinces[$i].id', '"${p.id}" ganda');
    if (!_inUnit(p.mapX) || !_inUnit(p.mapY)) {
      add('provinces[$i]', 'mapX dan mapY harus di rentang 0–1');
    }
  }
  final storyIds = <String>{};
  for (var i = 0; i < catalog.stories.length; i++) {
    final s = catalog.stories[i];
    if (!storyIds.add(s.id)) add('stories[$i].id', '"${s.id}" ganda');
    if (!RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$').hasMatch(s.id)) {
      add('stories[$i].id', '"${s.id}" harus huruf kecil dan tanda hubung');
    }
    if (s.path != 'stories/${s.id}') {
      add('stories[$i].path', 'harus "stories/${s.id}" (nama folder = id)');
    }
    if (!provinceIds.contains(s.provinceId)) {
      add('stories[$i].province', '"${s.provinceId}" tidak ada di provinces');
    }
  }
  return issues;
}

/// Aturan 2–10 dan 13 untuk satu cerita.
List<StoryIssue> validateStory(
  Story story, {
  required CatalogStory entry,
  required Quiz quiz,
}) {
  final v = _Validator(entry.id);
  v.matchesCatalog(story, entry, quiz); // aturan 2
  v.navigation(story); // aturan 3, 4, 5
  v.reachability(story); // aturan 6
  v.wordTiming(story); // aturan 7
  v.hotspots(story); // aturan 8
  v.dictionaryKeys(story); // aturan 9
  v.miniGames(story); // aturan 10
  v.quiz(story, quiz); // aturan 13
  return v.issues;
}

class _Validator {
  _Validator(this.storyId);

  final String storyId;
  final List<StoryIssue> issues = [];

  void _add(int rule, String path, String message, {String file = 'story.json'}) {
    issues.add(StoryIssue(
      storyId: storyId,
      file: file,
      path: path,
      message: message,
      rule: rule,
    ));
  }

  void matchesCatalog(Story story, CatalogStory entry, Quiz quiz) {
    if (story.id != entry.id) {
      _add(2, 'id', '"${story.id}" tidak sama dengan index.json "${entry.id}"');
    }
    if (story.title != entry.title) {
      _add(2, 'title',
          '"${story.title}" tidak sama dengan index.json "${entry.title}"');
    }
    if (story.level != entry.level) {
      _add(2, 'level',
          '"${story.level.code}" tidak sama dengan index.json "${entry.level.code}"');
    }
    if (quiz.storyId != entry.id) {
      _add(2, 'storyId',
          '"${quiz.storyId}" tidak sama dengan index.json "${entry.id}"',
          file: 'quiz.json');
    }
  }

  void navigation(Story story) {
    if (!story.pages.containsKey(story.startPage)) {
      _add(3, 'startPage', '"${story.startPage}" tidak ada di pages');
    }
    for (final page in story.pages.values) {
      final path = 'pages.${page.id}';
      final count = (page.next != null ? 1 : 0) +
          (page.choice != null ? 1 : 0) +
          (page.isEnd ? 1 : 0);
      if (count != 1) {
        _add(4, path,
            'harus punya tepat satu dari next, choice, atau end (ada $count)');
      }
      final next = page.next;
      if (next != null && !story.pages.containsKey(next)) {
        _add(5, '$path.next', 'menunjuk ke "$next" yang tidak ada');
      }
      final choice = page.choice;
      if (choice == null) continue;
      final n = choice.options.length;
      if (n < 2 || n > 3) {
        _add(5, '$path.choice.options', 'harus berisi 2–3 pilihan (ada $n)');
      }
      for (var i = 0; i < n; i++) {
        final target = choice.options[i].next;
        if (!story.pages.containsKey(target)) {
          _add(5, '$path.choice.options[$i].next',
              'menunjuk ke "$target" yang tidak ada');
        }
      }
    }
  }

  void reachability(Story story) {
    if (!story.pages.containsKey(story.startPage)) return; // sudah aturan 3

    // Halaman yang bisa dicapai dari startPage.
    final reached = <String>{};
    final queue = <String>[story.startPage];
    while (queue.isNotEmpty) {
      final id = queue.removeLast();
      if (!reached.add(id)) continue;
      queue.addAll(nextPagesOf(story, id));
    }
    for (final id in story.pages.keys) {
      if (!reached.contains(id)) {
        _add(6, 'pages.$id', 'tidak bisa dicapai dari startPage');
      }
    }

    // Putaran: setiap jalur harus berakhir di halaman end.
    const visiting = 1, done = 2;
    final state = <String, int>{};
    final reportedLoop = <String>{};
    void visit(String id, List<String> trail) {
      state[id] = visiting;
      for (final next in nextPagesOf(story, id)) {
        if (state[next] == visiting) {
          final loop = [...trail.sublist(trail.indexOf(next)), next];
          if (reportedLoop.add(next)) {
            _add(6, 'pages.$id',
                'membentuk putaran tanpa akhir: ${loop.join(' → ')}');
          }
        } else if (state[next] == null) {
          visit(next, [...trail, next]);
        }
      }
      state[id] = done;
    }

    visit(story.startPage, [story.startPage]);

    // Jalan buntu: halaman tanpa next, choice, atau end (sudah aturan 4)
    // tidak dilaporkan ulang di sini.
    final hasEnd = story.pages.values.any((p) => p.isEnd && reached.contains(p.id));
    if (!hasEnd) {
      _add(6, 'pages', 'tidak ada halaman end yang bisa dicapai dari startPage');
    }
  }

  void wordTiming(Story story) {
    for (final page in story.pages.values) {
      if (page.audio == null) continue;
      int? previousEnd;
      for (var i = 0; i < page.words.length; i++) {
        final w = page.words[i];
        final path = 'pages.${page.id}.words[$i]';
        final s = w.startMs, e = w.endMs;
        if (s == null || e == null) {
          _add(7, path, 'halaman punya audio, jadi kata wajib punya s dan e');
          continue;
        }
        if (s >= e) _add(7, path, 's ($s) harus lebih kecil dari e ($e)');
        if (previousEnd != null && s < previousEnd) {
          _add(7, path,
              's ($s) tumpang tindih atau tidak urut dengan kata sebelumnya (e = $previousEnd)');
        }
        previousEnd = e;
      }
    }
  }

  void hotspots(Story story) {
    for (final page in story.pages.values) {
      for (var i = 0; i < page.hotspots.length; i++) {
        final h = page.hotspots[i];
        final path = 'pages.${page.id}.hotspots[$i]';
        if (![h.x, h.y, h.w, h.h].every(_inUnit) || h.w <= 0 || h.h <= 0) {
          _add(8, path, 'x, y, w, h harus di rentang 0–1 dan w, h lebih dari 0');
        }
        if (h.x + h.w > 1) _add(8, path, 'x + w melebihi 1');
        if (h.y + h.h > 1) _add(8, path, 'y + h melebihi 1');
        // Dari tabel field halaman: rive + stateMachine + trigger, atau sound.
        if (h.rive == null && h.sound == null) {
          _add(8, path, 'harus punya rive atau sound');
        }
        if (h.rive != null && (h.stateMachine == null || h.trigger == null)) {
          _add(8, path, 'rive wajib disertai stateMachine dan trigger');
        }
      }
    }
  }

  void dictionaryKeys(Story story) {
    for (final page in story.pages.values) {
      for (var i = 0; i < page.words.length; i++) {
        final key = page.words[i].dictKey;
        if (key != null && !story.dictionary.containsKey(key)) {
          _add(9, 'pages.${page.id}.words[$i].dict',
              '"$key" tidak ada di dictionary');
        }
      }
    }
  }

  void miniGames(Story story) {
    for (var i = 0; i < story.miniGames.length; i++) {
      final game = story.miniGames[i];
      final path = 'minigames[$i]';
      final page = story.pages[game.afterPage];
      if (page == null) {
        _add(10, '$path.afterPage', 'menunjuk ke "${game.afterPage}" yang tidak ada');
      } else if (page.choice != null || page.isEnd) {
        _add(10, '$path.afterPage',
            '"${game.afterPage}" tidak boleh halaman choice atau end');
      }
      final ids = game.items.map((item) => item.id).toList();
      if (ids.toSet().length != ids.length) {
        _add(10, '$path.params.items', 'id item tidak boleh ganda');
      }
      final order = game.correctOrder;
      final sameSet = order.toSet().length == order.length &&
          order.length == ids.toSet().length &&
          order.toSet().containsAll(ids);
      if (!sameSet) {
        _add(10, '$path.params.correctOrder',
            'harus berisi semua id di items tepat satu kali');
      }
    }
  }

  void quiz(Story story, Quiz quiz) {
    void add(String path, String message) =>
        _add(13, path, message, file: 'quiz.json');
    final n = quiz.questions.length;
    if (n < 3 || n > 5) add('questions', 'harus berisi 3–5 soal (ada $n)');
    for (var i = 0; i < n; i++) {
      final q = quiz.questions[i];
      final path = 'questions[$i]';
      if (q.options.length < 2) add('$path.options', 'minimal 2 pilihan');
      if (q.type == QuestionType.reflective) {
        if (q.answer != null) add('$path.answer', 'soal reflective tidak boleh punya answer');
        continue;
      }
      final answer = q.answer;
      if (answer == null) {
        add('$path.answer', 'soal ${q.type.name} wajib punya answer');
      } else if (answer < 0 || answer >= q.options.length) {
        add('$path.answer', '$answer di luar jumlah pilihan (${q.options.length})');
      }
      if (q.explanation == null || q.explanation!.trim().isEmpty) {
        add('$path.explanation', 'soal ${q.type.name} wajib punya explanation');
      }
      final hint = q.hintPage;
      if (hint == null) {
        add('$path.hintPage', 'soal ${q.type.name} wajib punya hintPage');
      } else if (!story.pages.containsKey(hint)) {
        add('$path.hintPage', 'menunjuk ke "$hint" yang tidak ada');
      }
    }
  }
}

/// Halaman tujuan dari satu halaman (next atau semua pilihan cabang).
List<String> nextPagesOf(Story story, String pageId) {
  final page = story.pages[pageId];
  if (page == null) return const [];
  return [
    if (page.next != null && story.pages.containsKey(page.next)) page.next!,
    ...?page.choice?.options
        .map((o) => o.next)
        .where(story.pages.containsKey),
  ];
}
