import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/reader/data/narration/narration_speed.dart';
import 'package:jelajah_kisah/features/reader/domain/page_speech.dart';
import 'package:jelajah_kisah/features/reader/domain/reader_settings.dart';
import 'package:jelajah_kisah/features/reader/domain/word_index.dart';
import 'package:jelajah_kisah/features/story/domain/story.dart';

void main() {
  const timed = [
    Word(text: 'Dahulu', startMs: 0, endMs: 420),
    Word(text: 'kala,', startMs: 430, endMs: 760),
    Word(text: 'hiduplah', startMs: 800, endMs: 1200),
    Word(text: 'seorang', startMs: 1200, endMs: 1500),
  ];

  group('BCA-01: wordIndexAt (sorotan dari posisi audio)', () {
    test('BCA-01: kata aktif sesuai posisi milidetik', () {
      expect(wordIndexAt(timed, 0), 0);
      expect(wordIndexAt(timed, 419), 0);
      expect(wordIndexAt(timed, 430), 1);
      expect(wordIndexAt(timed, 1199), 2);
      expect(wordIndexAt(timed, 1200), 3);
      expect(wordIndexAt(timed, 1499), 3);
    });

    test('BCA-01: di jeda antar kata, kata sebelumnya tetap menyala', () {
      expect(wordIndexAt(timed, 425), 0);
      expect(wordIndexAt(timed, 780), 1);
    });

    test('BCA-01: sebelum kata pertama dan setelah kata terakhir tidak ada sorotan', () {
      const late = [Word(text: 'Ya', startMs: 200, endMs: 500)];
      expect(wordIndexAt(late, 100), -1);
      expect(wordIndexAt(timed, 1500), -1);
      expect(wordIndexAt(const [], 10), -1);
    });

    test('BCA-01: binary search tetap benar untuk halaman panjang', () {
      final words = [
        for (var i = 0; i < 150; i++)
          Word(text: 'k$i', startMs: i * 300, endMs: i * 300 + 250),
      ];
      for (var i = 0; i < 150; i++) {
        expect(wordIndexAt(words, i * 300 + 100), i);
      }
    });
  });

  group('BCA-01: pemetaan offset TTS ke indeks kata', () {
    const words = [
      Word(text: 'Ia'), Word(text: 'pergi.'), Word(text: 'Lalu'),
      Word(text: 'ia'), Word(text: 'pulang!'), Word(text: '"Halo?"'), Word(text: 'Tamat'),
    ];

    test('BCA-01: offset kata sesuai teks yang digabung spasi', () {
      expect(wordOffsetsOf(words.sublist(0, 3)), [0, 3, 10]);
      expect(wordIndexAtOffset([0, 3, 10], 0), 0);
      expect(wordIndexAtOffset([0, 3, 10], 5), 1);
      expect(wordIndexAtOffset([0, 3, 10], 10), 2);
      expect(wordIndexAtOffset([0, 3, 10], -1), -1);
    });

    test('BCA-01: halaman dipecah per kalimat, offset digeser ke indeks halaman', () {
      final sentences = splitSentences(words);
      expect(sentences.map((s) => s.text),
          ['Ia pergi.', 'Lalu ia pulang!', '"Halo?"', 'Tamat']);
      expect(sentences.map((s) => s.firstWord), [0, 2, 5, 6]);
      // "Lalu ia pulang!": offset 8 = "pulang!" = kata ke-4 di halaman.
      expect(sentences[1].pageWordIndexAt(8), 4);
      expect(sentences[1].pageWordIndexAt(0), 2);
    });

    test('BCA-02: kata diketuk dibacakan tanpa tanda baca', () {
      expect(speakableWord('kala,'), 'kala');
      expect(speakableWord('"Halo?"'), 'Halo');
      expect(speakableWord('Ke-2'), 'Ke-2');
      expect(speakableWord('...'), '');
    });
  });

  group('BCA-07: kecepatan narasi', () {
    test('BCA-07: tiga kecepatan 0,75x, 1x, 1,25x', () {
      expect(NarrationSpeed.values.map((s) => s.multiplier), [0.75, 1.0, 1.25]);
    });

    test('BCA-07: pemetaan ke just_audio dan flutter_tts', () {
      expect(NarrationSpeed.values.map(audioSpeedFor), [0.75, 1.0, 1.25]);
      expect(NarrationSpeed.values.map(ttsRateFor), [0.375, 0.5, 0.625]);
    });

    test('BCA-07: tiga tingkat ukuran huruf 1,0 / 1,2 / 1,4', () {
      expect(FontScaleLevel.values.map((f) => f.factor), [1.0, 1.2, 1.4]);
    });
  });
}
