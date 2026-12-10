import 'package:fixmycity/crm/crm_data.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_map.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Report _with(String? coordinates) {
  final base = seedReports(DateTime(2026, 12, 3)).first;
  return Report(
    id: base.id,
    ownerId: base.ownerId,
    ownerName: base.ownerName,
    photos: base.photos,
    category: base.category,
    locationText: base.locationText,
    coordinates: coordinates,
    streetOrArea: base.streetOrArea,
    description: base.description,
    status: base.status,
    submittedAt: base.submittedAt,
    history: base.history,
    ai: base.ai,
  );
}

void main() {
  group('report position on the CRM map', () {
    test('a report without GPS gets no position (nothing is invented)', () {
      expect(reportPoint(_with(null)), isNull);
      expect(isOnMap(_with(null)), isFalse);
    });

    test('a valid position inside Tiberias is placed', () {
      final p = reportPoint(_with('32.7940, 35.5310'))!;
      expect(p.lat, 32.7940);
      expect(p.lng, 35.5310);
      expect(isOnMap(_with('32.7940, 35.5310')), isTrue);
    });

    test('garbage and out-of-range coordinates are refused', () {
      for (final bad in ['abc', '32.79', '91, 35', '32, 181', '1,2,3', '']) {
        expect(reportPoint(_with(bad)), isNull, reason: bad);
      }
    });

    test('a real position outside the map area is not drawn', () {
      expect(reportPoint(_with('31.7683, 35.2137')), isNotNull);
      expect(isOnMap(_with('31.7683, 35.2137')), isFalse);
    });

    test('the unplaced count covers missing and outside positions', () {
      final list = [
        _with('32.7940, 35.5310'),
        _with(null),
        _with('31.7683, 35.2137'),
      ];
      expect(unplacedCount(list), 2);
    });

    test('every demo report has a position, so the demo map is not empty', () {
      final reports = seedReports(DateTime(2026, 12, 3));
      expect(unplacedCount(reports), 0);
    });
  });

  testWidgets('reports at the same spot can each be picked from the map', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final reports = seedReports(DateTime(2026, 12, 3));
    final shared = reports.where((r) => r.duplicateOf == 'R-4').toList();
    String? opened;
    await tester.pumpWidget(
      AppScope(
        state: createDemoState(now: DateTime(2026, 12, 3)),
        child: MaterialApp(
          home: Scaffold(
            body: CityMap(
              reports: shared,
              height: 600,
              onOpenReport: (id) => opened = id,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('${shared.length}'));
    await tester.pumpAndSettle();
    for (final r in shared) {
      expect(find.text('#FM-${r.id.substring(2)}'), findsOneWidget);
    }
    await tester.tap(find.text('#FM-${shared.last.id.substring(2)}'));
    await tester.pumpAndSettle();
    expect(opened, shared.last.id);
  });
}
