import 'dart:math';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/features/minigame/sequence/sequence_layout.dart';
import 'package:jelajah_kisah/features/minigame/sequence/sequence_rules.dart';

void main() {
  const order = ['timun', 'jarum', 'garam', 'terasi'];

  group('sequence_rules', () {
    test('BCA-06: kartu benar ditempatkan satu per satu sampai selesai', () {
      var s = SequenceSession(order);
      for (var i = 0; i < order.length; i++) {
        expect(s.expected, order[i]);
        final (next, outcome) = s.tap(order[i]);
        expect(outcome, i == order.length - 1 ? SequenceOutcome.done : SequenceOutcome.placed);
        s = next;
        expect(s.placedCount, i + 1);
        expect(s.isPlaced(order[i]), isTrue);
      }
      expect(s.isDone, isTrue);
      expect(s.expected, isNull);
    });

    test('BCA-06: tidak bisa gagal, keliru berkali-kali tetap bisa diselesaikan', () {
      var s = SequenceSession(order);
      for (var i = 0; i < 50; i++) {
        final (next, outcome) = s.tap('terasi');
        expect(outcome, SequenceOutcome.wrong);
        s = next;
      }
      for (final id in order) {
        s = s.tap(id).$1;
      }
      expect(s.isDone, isTrue);
    });

    test('BCA-06: petunjuk menyala setelah 3 kali keliru dan hilang setelah kartu benar', () {
      var s = SequenceSession(order).tap('timun').$1;
      for (var i = 0; i < kSequenceHintAfter - 1; i++) {
        s = s.tap('garam').$1;
        expect(s.hintId, isNull, reason: 'keliru ke-${i + 1}');
      }
      s = s.tap('terasi').$1;
      expect(s.hintId, 'jarum');
      s = s.tap('jarum').$1;
      expect(s.hintId, isNull);
      expect(s.wrongStreak, 0);
    });

    test('BCA-06: kartu yang sudah ditempatkan, tidak dikenal, atau setelah selesai diabaikan', () {
      var s = SequenceSession(order).tap('timun').$1;
      expect(s.tap('timun').$2, SequenceOutcome.ignored);
      expect(s.tap('apel').$2, SequenceOutcome.ignored);
      expect(s.tap('timun').$1.wrongStreak, 0, reason: 'diabaikan bukan keliru');
      for (final id in order.skip(1)) {
        s = s.tap(id).$1;
      }
      expect(s.tap('terasi').$2, SequenceOutcome.ignored);
    });

    test('BCA-06: urutan acak berisi semua kartu dan tidak pernah sama dengan urutan benar', () {
      for (var seed = 0; seed < 200; seed++) {
        final shuffled = shuffledOrder(order, Random(seed));
        expect(shuffled, unorderedEquals(order));
        expect(shuffled, isNot(equals(order)), reason: 'seed $seed');
      }
      expect(shuffledOrder(['satu'], Random(1)), ['satu']);
    });
  });

  group('sequence_layout', () {
    // Area game kira-kira di HP potret, HP lanskap, dan tablet lanskap.
    const areas = [Size(328, 440), Size(608, 190), Size(1248, 560)];

    for (final area in areas) {
      for (var count = 2; count <= 6; count++) {
        test('BCA-06: $count kartu muat di area $area tanpa tumpang tindih', () {
          final layout = SequenceLayout.of(area, count);
          final all = [...layout.slots, ...layout.homes];
          final bounds = Offset.zero & area;
          for (final r in all) {
            expect(bounds.inflate(0.01).contains(r.topLeft) &&
                bounds.inflate(0.01).contains(r.bottomRight), isTrue, reason: '$r');
            expect(r.width, greaterThanOrEqualTo(48), reason: 'area sentuh minimal 48 dp');
          }
          for (var i = 0; i < all.length; i++) {
            for (var j = i + 1; j < all.length; j++) {
              expect(all[i].intersect(all[j]).width > 0 && all[i].intersect(all[j]).height > 0,
                  isFalse, reason: '${all[i]} dan ${all[j]}');
            }
          }
          expect(layout.slots.map((r) => r.bottom).reduce(max),
              lessThanOrEqualTo(layout.homes.map((r) => r.top).reduce(min)),
              reason: 'slot di atas, kartu di bawah');
        });
      }
    }
  });
}
