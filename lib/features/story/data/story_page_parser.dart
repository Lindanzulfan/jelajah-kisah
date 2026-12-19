// Parser satu halaman dan satu mini-game di story.json. Dart murni.

import '../domain/story.dart';
import 'json_reader.dart';

StoryPage? parsePage(JsonReader r, String pageId, Object? raw) {
  final path = 'pages.$pageId';
  final json = r.asMap(raw, path);
  if (json == null) return null;
  final image = r.string(json, 'image', path);

  final words = <Word>[];
  final rawWords = r.list(json, 'words', path);
  if (rawWords != null && rawWords.isEmpty) {
    r.error('$path.words', 'tidak boleh kosong');
  }
  for (var i = 0; i < (rawWords?.length ?? 0); i++) {
    final wPath = '$path.words[$i]';
    final w = r.asMap(rawWords![i], wPath);
    if (w == null) continue;
    final text = r.string(w, 't', wPath);
    if (text == null) continue;
    words.add(Word(
      text: text,
      startMs: r.integer(w, 's', wPath, required: false),
      endMs: r.integer(w, 'e', wPath, required: false),
      dictKey: r.string(w, 'dict', wPath, required: false),
    ));
  }

  final hotspots = <Hotspot>[];
  final rawHotspots = r.list(json, 'hotspots', path, required: false);
  for (var i = 0; i < (rawHotspots?.length ?? 0); i++) {
    final hPath = '$path.hotspots[$i]';
    final h = r.asMap(rawHotspots![i], hPath);
    if (h == null) continue;
    final x = r.number(h, 'x', hPath);
    final y = r.number(h, 'y', hPath);
    final w = r.number(h, 'w', hPath);
    final hh = r.number(h, 'h', hPath);
    if (x == null || y == null || w == null || hh == null) continue;
    hotspots.add(Hotspot(
      x: x,
      y: y,
      w: w,
      h: hh,
      rive: r.string(h, 'rive', hPath, required: false),
      stateMachine: r.string(h, 'stateMachine', hPath, required: false),
      trigger: r.string(h, 'trigger', hPath, required: false),
      sound: r.string(h, 'sound', hPath, required: false),
    ));
  }

  Choice? choice;
  final c = r.object(json, 'choice', path, required: false);
  if (c != null) {
    final cPath = '$path.choice';
    final prompt = r.string(c, 'prompt', cPath);
    final options = <ChoiceOption>[];
    final rawOptions = r.list(c, 'options', cPath) ?? const [];
    for (var i = 0; i < rawOptions.length; i++) {
      final oPath = '$cPath.options[$i]';
      final o = r.asMap(rawOptions[i], oPath);
      if (o == null) continue;
      final label = r.string(o, 'label', oPath);
      final next = r.string(o, 'next', oPath);
      if (label != null && next != null) {
        options.add(ChoiceOption(label: label, next: next));
      }
    }
    if (prompt != null) {
      choice = Choice(prompt: prompt, options: List.unmodifiable(options));
    }
  }

  if (image == null) return null;
  return StoryPage(
    id: pageId,
    image: image,
    words: List.unmodifiable(words),
    audio: r.string(json, 'audio', path, required: false),
    hotspots: List.unmodifiable(hotspots),
    next: r.string(json, 'next', path, required: false),
    choice: choice,
    isEnd: r.boolean(json, 'end', path, required: false) ?? false,
  );
}

MiniGame? parseMiniGame(JsonReader r, String path, Object? raw) {
  final json = r.asMap(raw, path);
  if (json == null) return null;
  final afterPage = r.string(json, 'afterPage', path);
  final template = r.string(json, 'template', path);
  if (template != null && template != MiniGame.templateSequence) {
    r.error('$path.template', '"$template" tidak dikenal, harus "sequence"');
    return null;
  }
  final params = r.object(json, 'params', path);
  if (params == null || afterPage == null || template == null) return null;

  final pPath = '$path.params';
  final prompt = r.string(params, 'prompt', pPath);
  final items = <SequenceItem>[];
  final rawItems = r.list(params, 'items', pPath) ?? const [];
  for (var i = 0; i < rawItems.length; i++) {
    final iPath = '$pPath.items[$i]';
    final item = r.asMap(rawItems[i], iPath);
    if (item == null) continue;
    final id = r.string(item, 'id', iPath);
    final label = r.string(item, 'label', iPath);
    if (id == null || label == null) continue;
    items.add(SequenceItem(
      id: id,
      label: label,
      image: r.string(item, 'image', iPath, required: false),
    ));
  }
  final order = r.strings(params, 'correctOrder', pPath);
  if (prompt == null || order == null) return null;
  return MiniGame(
    afterPage: afterPage,
    template: template,
    prompt: prompt,
    items: List.unmodifiable(items),
    correctOrder: List.unmodifiable(order),
  );
}

