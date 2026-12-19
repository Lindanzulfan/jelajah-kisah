// Pemecahan teks halaman menjadi kalimat untuk TTS. Dart murni.
//
// Beberapa engine TTS Android berhenti mengirim progres setelah tanda titik,
// tanda tanya, atau tanda seru. Karena itu TTS membacakan halaman per
// kalimat, dan offset progres digeser ke posisi kalimat di halaman.

import '../../story/domain/story.dart';
import 'word_index.dart';

class SpeechSentence {
  const SpeechSentence({
    required this.firstWord,
    required this.text,
    required this.wordOffsets,
  });

  /// Indeks kata pertama kalimat ini di halaman.
  final int firstWord;
  final String text;

  /// Offset awal setiap kata, relatif terhadap [text].
  final List<int> wordOffsets;

  int get wordCount => wordOffsets.length;

  /// Indeks kata di halaman untuk offset progres TTS di dalam kalimat ini.
  int pageWordIndexAt(int offset) {
    final local = wordIndexAtOffset(wordOffsets, offset);
    return local < 0 ? -1 : firstWord + local;
  }
}

final _sentenceEnd = RegExp(r'''[.!?]["'”’)\]]*$''');

/// Kata yang diakhiri `.`, `!`, atau `?` (boleh diikuti tanda kutip atau
/// kurung tutup) menutup kalimat.
List<SpeechSentence> splitSentences(List<Word> words) {
  final sentences = <SpeechSentence>[];
  var start = 0;
  for (var i = 0; i < words.length; i++) {
    final isLast = i == words.length - 1;
    if (_sentenceEnd.hasMatch(words[i].text) || isLast) {
      final part = words.sublist(start, i + 1);
      sentences.add(SpeechSentence(
        firstWord: start,
        text: part.map((w) => w.text).join(' '),
        wordOffsets: List.unmodifiable(wordOffsetsOf(part)),
      ));
      start = i + 1;
    }
  }
  return sentences;
}

final _edgePunctuation = RegExp(r'''^[^\p{L}\p{N}]+|[^\p{L}\p{N}]+$''', unicode: true);

/// Teks kata tanpa tanda baca di awal dan akhir, untuk dibacakan sendiri.
String speakableWord(String text) => text.replaceAll(_edgePunctuation, '');
