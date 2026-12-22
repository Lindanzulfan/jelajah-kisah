import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../features/reader/presentation/reader_harness.dart';

/// M8: setiap layar dibuka di HP dan tablet, potret dan lanskap, tanpa
/// meluap atau error (ui-anak.instructions.md, tata letak).
void main() {
  const sizes = [
    Size(360, 640), // HP potret
    Size(640, 360), // HP lanskap
    Size(800, 1280), // tablet 10 inci potret
    Size(1280, 800), // tablet 10 inci lanskap
  ];
  const routes = [
    '/',
    '/profile/new',
    '/map',
    '/library',
    '/collection',
    '/province/provinsi-uji',
    '/story/cerita-uji',
    '/story/cerita-uji/read',
    '/story/cerita-uji/minigame/p02',
    '/story/cerita-uji/quiz',
    '/story/cerita-uji/reward',
  ];

  for (final size in sizes) {
    testWidgets('M8: semua layar tampil tanpa meluap di $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness(withProfile: true);
      await h.open(tester, location: '/map');
      for (final route in routes) {
        await h.go(tester, route);
        expect(tester.takeException(), isNull, reason: route);
      }
    });

    testWidgets('M8: pin provinsi di peta terlihat dan bisa diketuk di $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness(withProfile: true);
      await h.open(tester, location: '/map');
      final pin = find.byKey(const ValueKey('province-provinsi-uji'));
      final rect = tester.getRect(pin);
      expect((Offset.zero & size).contains(rect.center), isTrue, reason: '$rect');
      expect(rect.width, greaterThanOrEqualTo(48));
      expect(rect.height, greaterThanOrEqualTo(48));
      await h.tapKey(tester, 'province-provinsi-uji');
      expect(h.currentPath, '/province/provinsi-uji');
    });
  }

  for (final size in const [Size(800, 1280), Size(1280, 800)]) {
    testWidgets('M8: di tablet seluruh peta muat dalam satu layar ($size)', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final h = ReaderHarness(withProfile: true);
      await h.open(tester, location: '/map');
      expect(find.byKey(const ValueKey('map-viewer')), findsNothing,
          reason: 'tablet tidak perlu digeser');
      final map = tester.getRect(find.bySemanticsLabel(RegExp('Peta Indonesia')).first);
      expect((Offset.zero & size).inflate(0.5).contains(map.topLeft), isTrue, reason: '$map');
      expect((Offset.zero & size).inflate(0.5).contains(map.bottomRight), isTrue, reason: '$map');
    });
  }
}
