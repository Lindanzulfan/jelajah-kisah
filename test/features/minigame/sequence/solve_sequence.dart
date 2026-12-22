import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Urutan benar mini-game cerita uji (setelah halaman p02).
const List<String> kFixtureSequence = ['topi', 'tas', 'bekal'];

/// Mengetuk kartu mini-game sesuai [order], lalu tombol Lanjut membaca.
Future<void> solveSequence(WidgetTester tester,
    {List<String> order = kFixtureSequence}) async {
  for (final id in order) {
    await tester.tap(find.byKey(ValueKey('sequence-card-$id')));
    await tester.pumpAndSettle();
  }
  await tester.tap(find.byKey(const ValueKey('minigame-continue')));
  await tester.pumpAndSettle();
}
