import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/core/strings/app_strings.dart';
import 'package:jelajah_kisah/features/reader/data/drift_progress_repository.dart';
import 'package:material_ui/material_ui.dart';

import '../../reader/presentation/reader_harness.dart';

void main() {
  testWidgets('Rak Buku: kosong sebelum membaca', (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/library');
    expect(find.text(AppStrings.libraryEmpty), findsOneWidget);
  });

  testWidgets('BCA-08: Lanjutkan membaca membuka cerita di halaman terakhir',
      (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/library');
    await h.container
        .read(progressRepositoryProvider)
        .savePage('raka', 'cerita-uji', 'p02', ['p01', 'p02']);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.libraryContinue), findsOneWidget);
    expect(find.byKey(const ValueKey('continue-cerita-uji')), findsOneWidget);
    expect(find.text(AppStrings.libraryNoneFinished), findsOneWidget);

    await h.tapKey(tester, 'continue-cerita-uji');
    expect(h.currentPath, '/story/cerita-uji/read');
    expect(h.pageText(tester), isNot(startsWith('Tokoh Uji berjalan')),
        reason: 'lanjut dari p02, tidak dari awal');
    expect(find.byKey(const ValueKey('reader-back')), findsOneWidget);
  });

  testWidgets('Rak Buku: cerita yang selesai pindah ke Sudah selesai', (tester) async {
    final h = ReaderHarness(withProfile: true);
    await h.open(tester, location: '/library');
    final repo = h.container.read(progressRepositoryProvider);
    await repo.savePage('raka', 'cerita-uji', 'p04a', ['p01', 'p02', 'p03', 'p04a']);
    await repo.markCompleted('raka', 'cerita-uji');
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('continue-cerita-uji')), findsNothing);
    expect(find.byKey(const ValueKey('finished-cerita-uji')), findsOneWidget);
    expect(find.text(AppStrings.libraryNoneInProgress), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-done')), findsOneWidget);

    await h.tapKey(tester, 'finished-cerita-uji');
    expect(h.currentPath, '/story/cerita-uji');
  });
}
