// Model cerita dari story.json. Dart murni.

import 'catalog.dart';

class Word {
  const Word({required this.text, this.startMs, this.endMs, this.dictKey});

  final String text;
  final int? startMs;
  final int? endMs;

  /// Kunci ke [Story.dictionary].
  final String? dictKey;
}

class DictionaryEntry {
  const DictionaryEntry({
    required this.key,
    required this.meaning,
    this.image,
    this.audio,
  });

  final String key;
  final String meaning;
  final String? image;
  final String? audio;
}

/// Area ilustrasi yang bisa disentuh. Koordinat berupa pecahan 0–1.
class Hotspot {
  const Hotspot({
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    this.rive,
    this.stateMachine,
    this.trigger,
    this.sound,
  });

  final double x;
  final double y;
  final double w;
  final double h;
  final String? rive;
  final String? stateMachine;
  final String? trigger;
  final String? sound;
}

class ChoiceOption {
  const ChoiceOption({required this.label, required this.next});

  final String label;
  final String next;
}

class Choice {
  const Choice({required this.prompt, required this.options});

  final String prompt;
  final List<ChoiceOption> options;
}

/// Satu halaman. Parser tidak memaksa "tepat satu dari next, choice, end";
/// itu dicek validator (aturan 4) supaya semua masalah bisa dilaporkan.
class StoryPage {
  const StoryPage({
    required this.id,
    required this.image,
    required this.words,
    this.audio,
    this.hotspots = const [],
    this.next,
    this.choice,
    this.isEnd = false,
  });

  final String id;
  final String image;
  final List<Word> words;
  final String? audio;
  final List<Hotspot> hotspots;
  final String? next;
  final Choice? choice;
  final bool isEnd;

  /// Teks halaman: semua kata digabung dengan spasi.
  String get text => words.map((w) => w.text).join(' ');
}

class SequenceItem {
  const SequenceItem({required this.id, required this.label, this.image});

  final String id;
  final String label;
  final String? image;
}

/// Mini-game. Prototipe hanya punya template `sequence`.
class MiniGame {
  const MiniGame({
    required this.afterPage,
    required this.template,
    required this.prompt,
    required this.items,
    required this.correctOrder,
  });

  static const String templateSequence = 'sequence';

  final String afterPage;
  final String template;
  final String prompt;
  final List<SequenceItem> items;
  final List<String> correctOrder;
}

class CharacterCard {
  const CharacterCard({
    required this.id,
    required this.name,
    required this.image,
  });

  final String id;
  final String name;
  final String image;
}

class Story {
  const Story({
    required this.schemaVersion,
    required this.id,
    required this.title,
    required this.lang,
    required this.level,
    required this.startPage,
    required this.characterCard,
    required this.dictionary,
    required this.pages,
    required this.miniGames,
  });

  final int schemaVersion;
  final String id;
  final String title;
  final String lang;
  final StoryLevel level;
  final String startPage;
  final CharacterCard characterCard;
  final Map<String, DictionaryEntry> dictionary;
  final Map<String, StoryPage> pages;
  final List<MiniGame> miniGames;
}
