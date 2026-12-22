import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/quiz/presentation/hint_page_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../reader/presentation/reader_harness.dart';
import '../../story/story_fixture.dart';
import '../../minigame/sequence/solve_sequence.dart';

/// Merah dominan: komponen merah jauh di atas hijau dan biru.
bool _isRed(Color c) => c.a > 0 && c.r > 0.6 && c.g < 0.35 && c.b < 0.35;

/// D-006: tidak ada warna merah, tanda silang, atau kata "Salah" di layar kuis.
void expectNoPunishment(WidgetTester tester) {
  final body = find.byType(ListView);
  final colors = <Color?>[
    for (final w in tester.widgetList<Material>(find.descendant(of: body, matching: find.byType(Material))))
      w.color,
    for (final w in tester.widgetList<Icon>(find.descendant(of: body, matching: find.byType(Icon))))
      IconTheme.of(tester.element(find.byWidget(w))).color,
    for (final w in tester.widgetList<Container>(find.descendant(of: body, matching: find.byType(Container))))
      (w.decoration as BoxDecoration?)?.color,
    for (final e in find.descendant(of: body, matching: find.byType(RichText)).evaluate())
      (e.widget as RichText).text.style?.color,
  ];
  expect(colors.whereType<Color>().where(_isRed), isEmpty, reason: 'warna merah');
  for (final icon in [Icons.close, Icons.close_rounded, Icons.cancel, Icons.cancel_rounded, Icons.clear]) {
    expect(find.descendant(of: body, matching: find.byIcon(icon)), findsNothing);
  }
  expect(find.textContaining(RegExp('salah', caseSensitive: false)), findsNothing);
}

/// Membaca cerita uji lewat cabang pertama sampai halaman end, lalu ke kuis.
Future<void> readToQuiz(WidgetTester tester, ReaderHarness h) async {
  await h.tapKey(tester, 'reader-next');
  await h.tapKey(tester, 'reader-next');
  await solveSequence(tester);
  await h.tapKey(tester, 'choice-0');
  await h.tapKey(tester, 'reader-finish');
}

String promptText(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const ValueKey('quiz-prompt'))).data!;

Future<void> scrollTo(WidgetTester tester, String key) =>
    tester.ensureVisible(find.byKey(ValueKey(key)));

Future<void> tap(WidgetTester tester, ReaderHarness h, String key) async {
  await scrollTo(tester, key);
  await tester.pumpAndSettle();
  await h.tapKey(tester, key);
}

void main() {
  testWidgets('KUI-01: kuis 3 soal campuran tampil setelah halaman end', (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester);
    await readToQuiz(tester, h);
    expect(h.currentPath, '/story/cerita-uji/quiz');
    expect(find.text(AppStrings.quizProgress(1, 3)), findsOneWidget);
    expect(promptText(tester), 'Ke mana Tokoh Uji berjalan?');
    for (var i = 0; i < 3; i++) {
      expect(tester.getSize(find.byKey(ValueKey('option-$i'))).height,
          greaterThanOrEqualTo(64));
      final label = tester.widget<RichText>(find.descendant(
          of: find.byKey(ValueKey('option-$i')), matching: find.byType(RichText)).first);
      expect(label.text.style?.fontFamily, 'Andika', reason: 'option-$i');
    }
  });

  testWidgets('KUI-02: jenjang B membacakan soal dan pilihan secara otomatis', (tester) async {
    final h = ReaderHarness();
    await h.open(tester, location: '/story/cerita-uji/quiz');
    expect(h.narration.spoken,
        ['Ke mana Tokoh Uji berjalan?', 'Ke tepi sungai', 'Ke pasar', 'Ke sekolah']);
  });

  testWidgets('KUI-02: jenjang C tidak membacakan otomatis, tombol speaker membacakan soal',
      (tester) async {
    final index = fixtureJson('index.json');
    index['stories'][0]['level'] = 'C';
    final story = fixtureJson('cerita-uji/story.json')..['level'] = 'C';
    final h = ReaderHarness(overrides: {
      'assets/stories/index.json': jsonEncode(index),
      'assets/stories/cerita-uji/story.json': jsonEncode(story),
    });
    await h.open(tester, location: '/story/cerita-uji/quiz');
    expect(h.narration.spoken, isEmpty);
    await h.tapKey(tester, 'quiz-listen');
    expect(h.narration.spoken.first, 'Ke mana Tokoh Uji berjalan?');
  });

  testWidgets('KUI-03: keliru pertama memberi penjelasan, petunjuk halaman, dan kesempatan lagi',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/story/cerita-uji/quiz');
    await h.tapKey(tester, 'option-1');

    expect(find.text(AppStrings.quizTryAgain), findsOneWidget);
    expect(find.text('Tokoh Uji berjalan ke tepi sungai.'), findsOneWidget);
    expect(find.byKey(const ValueKey('quiz-next')), findsNothing);
    expect(find.bySemanticsLabel('Ke pasar. ${AppStrings.quizAlreadyTried}'), findsOneWidget);
    expectNoPunishment(tester);

    await tap(tester, h, 'quiz-hint');
    expect(find.byType(HintPageSheet), findsOneWidget);
    expect(tester.widget<Text>(find.byKey(const ValueKey('hint-text'))).data,
        'Tokoh Uji berjalan ke tepi sungai.');
    Navigator.of(tester.element(find.byType(HintPageSheet))).pop();
    await tester.pumpAndSettle();

    await tap(tester, h, 'option-0');
    expect(find.text(AppStrings.quizCorrect), findsOneWidget);
    expectNoPunishment(tester);

    final attempts = await h.db.select(h.db.quizAttempts).get();
    expect(attempts.map((a) => (a.selectedIndex, a.attemptNo, a.isCorrect)),
        [(1, 1, false), (0, 2, true)]);
  });

  testWidgets('KUI-03: keliru kedua menunjukkan jawaban yang tepat dengan nada menyemangati',
      (tester) async {
    final h = ReaderHarness();
    await h.open(tester, location: '/story/cerita-uji/quiz');
    await h.tapKey(tester, 'option-1');
    await tap(tester, h, 'option-2');
    expect(find.textContaining(AppStrings.quizRevealEncourage), findsOneWidget);
    expect(find.textContaining('"Ke tepi sungai"'), findsOneWidget);
    expect(find.bySemanticsLabel('Ke tepi sungai. ${AppStrings.quizRightAnswer}'), findsOneWidget);
    expect(find.byKey(const ValueKey('quiz-hint')), findsNothing);
    expect(find.byKey(const ValueKey('quiz-next')), findsOneWidget);
    expectNoPunishment(tester);
  });

  testWidgets('KOL-01: kuis selesai memberi kartu sekali, cerita diulang tidak memberi kartu baru',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester);
    await readToQuiz(tester, h);

    Future<void> finishQuiz() async {
      await h.tapKey(tester, 'option-0');
      await tap(tester, h, 'quiz-next');
      await h.tapKey(tester, 'option-0');
      await tap(tester, h, 'quiz-next');
      await h.tapKey(tester, 'option-2');
      expect(find.text(AppStrings.quizThanks), findsOneWidget, reason: 'soal reflektif');
      await tap(tester, h, 'quiz-next');
    }

    await finishQuiz();
    expect(h.currentPath, '/story/cerita-uji/reward');
    expect(find.text(AppStrings.rewardTitle), findsOneWidget);
    expect(find.text('Tokoh Uji'), findsOneWidget);
    final progress = await h.db.select(h.db.readingProgress).getSingle();
    expect(progress.completedAt, isNotNull);

    // Baca lagi dari awal lewat cabang kedua, lalu kuis lagi.
    await h.tapKey(tester, 'reward-read-again');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.pageText(tester), startsWith('Tokoh Uji berjalan'));
    await h.tapKey(tester, 'reader-next');
    await h.tapKey(tester, 'reader-next');
    await solveSequence(tester);
    await h.tapKey(tester, 'choice-1');
    await h.tapKey(tester, 'reader-next');
    await h.tapKey(tester, 'reader-finish');
    await finishQuiz();

    expect(find.text(AppStrings.rewardAlreadyOwned), findsOneWidget);
    expect(await h.db.select(h.db.collectedCards).get(), hasLength(1));

    await h.tapKey(tester, 'reward-collection');
    expect(h.currentPath, '/collection');
    expect(find.text('Tokoh Uji'), findsOneWidget);
    expect(find.byKey(const ValueKey('collection-empty')), findsNothing);
  });

  testWidgets('KOL-01: membuka layar hadiah tanpa menyelesaikan kuis tidak memberi kartu',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/story/cerita-uji/reward');
    expect(find.text(AppStrings.rewardNotYet), findsOneWidget);
    expect(await h.db.select(h.db.collectedCards).get(), isEmpty);
  });

  testWidgets('KOL-01: Koleksi menampilkan siluet untuk kartu yang belum didapat, ceritanya tetap bisa dibuka',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/collection');
    expect(find.byKey(const ValueKey('collection-empty')), findsOneWidget);
    expect(find.bySemanticsLabel('Cerita Uji. ${AppStrings.collectionLocked}'), findsOneWidget);
    await h.tapKey(tester, 'card-cerita-uji');
    expect(h.currentPath, '/story/cerita-uji/read');
  });
}
