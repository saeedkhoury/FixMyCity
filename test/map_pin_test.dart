// C-07, FR-21: the position of a report chosen on a map (SCR-08), with and
// without dragging.
import 'dart:async';

import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_data.dart';
import 'package:fixmycity/data/ai_service.dart';
import 'package:fixmycity/data/report_json.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/service_area.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/new_report_controller.dart';
import 'package:fixmycity/ui/location_pin_map.dart';
import 'package:fixmycity/ui/map_parts.dart';
import 'package:fixmycity/ui/screens/new_report_screen.dart';
import 'package:fixmycity/ui/screens/set_location_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';

/// Map pictures that never arrive ([broken]: that fail to load).
class _Tiles extends TileProvider {
  _Tiles({this.broken = false});
  final bool broken;

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      _Picture(coordinates, broken: broken);
}

class _Picture extends ImageProvider<_Picture> {
  const _Picture(this.at, {required this.broken});
  final TileCoordinates at;
  final bool broken;

  @override
  Future<_Picture> obtainKey(ImageConfiguration configuration) async => this;

  @override
  ImageStreamCompleter loadImage(_Picture key, ImageDecoderCallback decode) =>
      OneFrameImageStreamCompleter(
        broken
            ? Future<ImageInfo>.error(StateError('offline'))
            : Completer<ImageInfo>().future,
      );
}

NewReportController _form() => NewReportController(
  ai: SimulatedAiService(delay: Duration.zero),
  aiAllowed: () => false,
);

void _phone(WidgetTester tester, [Size size = const Size(390, 844)]) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Opens Set Location alone; the returned list receives the answer.
Future<List<LocationChoice?>> _open(
  WidgetTester tester, {
  String? text,
  String? coordinates,
  AppLanguage language = AppLanguage.en,
  bool broken = false,
}) async {
  _phone(tester);
  debugMapTiles = () => _Tiles(broken: broken);
  addTearDown(() => debugMapTiles = null);
  final state = createDemoState(language: language)..signedIn(demoResident);
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  final answers = <LocationChoice?>[];
  unawaited(
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .push(
          MaterialPageRoute<LocationChoice>(
            builder: (_) =>
                SetLocationScreen(text: text, coordinates: coordinates),
          ),
        )
        .then(answers.add),
  );
  await tester.pumpAndSettle();
  return answers;
}

Future<void> _press(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      100,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _confirm(WidgetTester tester) =>
    _press(tester, find.text('Confirm'));

void main() {
  group('the form', () {
    test('a pin replaces a detected position and is remembered as such', () {
      final form = _form()
        ..useDetectedPosition('32.79590, 35.53000', 'HaGalil Street');
      expect(form.positionFromMap, isFalse);
      form.setLocation(text: null, coordinates: '32.79000, 35.53100');
      expect(form.coordinates, '32.79000, 35.53100');
      expect(form.positionFromMap, isTrue);
      expect(form.toDraft().positionFromMap, isTrue);
      expect(form.streetOrArea, 'HaGalil Street', reason: 'can be corrected');
    });

    test('confirming without moving the pin keeps "detected"', () {
      final form = _form()..useDetectedPosition('32.79590, 35.53000', null);
      form.setLocation(text: 'By the school', coordinates: form.coordinates);
      expect(form.positionFromMap, isFalse);
      expect(form.typedLocation, 'By the school');
    });

    test('removing the pin removes the street it had filled in', () {
      final form = _form()
        ..useDetectedPosition('32.79590, 35.53000', 'HaGalil Street');
      form.setLocation(text: 'By the school', coordinates: null);
      expect(form.coordinates, isNull);
      expect(form.streetOrArea, isEmpty);
    });
  });

  test('how the position was set survives the trip through JSON', () {
    const draft = ReportDraft(
      submissionId: 's',
      photos: [],
      category: null,
      locationText: null,
      coordinates: '32.79000, 35.53100',
      positionFromMap: true,
      streetOrArea: 'x',
      description: '',
      ai: AiRecord(),
    );
    expect(draftFromJson(draftToJson(draft)).positionFromMap, isTrue);
    final repo = createDemoState().repository;
    final report = repo.submit(
      demoResident,
      ReportDraft(
        submissionId: 's',
        photos: [samplePhotos.first],
        category: ReportCategory.other,
        locationText: null,
        coordinates: '32.79000, 35.53100',
        positionFromMap: true,
        streetOrArea: 'HaGalil Street',
        description: '',
        ai: const AiRecord(),
      ),
    );
    expect(report.positionFromMap, isTrue);
    expect(reportFromJson(reportToJson(report)).positionFromMap, isTrue);
  });

  test('only Operators see the coordinates (C07-A7, FR-67)', () {
    final repo = createDemoState().repository;
    final report = repo.submit(
      demoResident,
      ReportDraft(
        submissionId: 's',
        photos: [samplePhotos.first],
        category: ReportCategory.other,
        locationText: null,
        coordinates: '32.79111, 35.53111',
        positionFromMap: true,
        streetOrArea: 'HaGalil Street',
        description: '',
        ai: const AiRecord(),
      ),
    );
    expect(
      positionLine(const Strings(AppLanguage.en), report),
      'Position chosen on the map: 32.79111, 35.53111',
    );
    final public = repo.cityReports().map(publicToJson).toList();
    expect(public.map((p) => p['streetOrArea']), contains('HaGalil Street'));
    expect('$public', isNot(contains('32.79111')));
  });

  test('a position is written with five decimals and read back', () {
    final text = formatPosition(32.7912345, 35.5);
    expect(text, '32.79123, 35.50000');
    expect(parsePosition(text), (lat: 32.79123, lng: 35.5));
    for (final bad in [null, '', 'abc', '91, 35', '1, 2, 3']) {
      expect(parsePosition(bad), isNull, reason: '$bad');
    }
  });

  group('the map on Set Location', () {
    testWidgets('a tap places the pin where it was tapped', (tester) async {
      final answers = await _open(tester);
      final map = find.byType(LocationPinMap);
      await tester.tapAt(tester.getCenter(map) + const Offset(40, 0));
      await tester.pumpAndSettle(const Duration(seconds: 1));
      await _confirm(tester);
      final at = parsePosition(answers.single!.coordinates)!;
      expect(answers.single!.text, isNull);
      expect(at.lat, closeTo(32.794, 0.002));
      expect(at.lng, greaterThan(35.532));
    });

    testWidgets('buttons place and move the pin without dragging (NFR-A11)', (
      tester,
    ) async {
      final answers = await _open(tester, coordinates: '32.79590, 35.53000');
      await _press(tester, find.byTooltip('Move the pin north'));
      await _press(tester, find.byTooltip('Move the pin east'));
      await _confirm(tester);
      final at = parsePosition(answers.single!.coordinates)!;
      expect(at.lat, greaterThan(32.7959));
      expect(at.lng, greaterThan(35.53));
      expect(at.lat, closeTo(32.7959, 0.002));
    });

    testWidgets('without a position a button puts the pin on the map', (
      tester,
    ) async {
      final answers = await _open(tester);
      expect(find.byTooltip('Move the pin north'), findsNothing);
      await _press(tester, find.text('Put a pin in the middle of the map'));
      expect(find.byTooltip('Move the pin north'), findsOne);
      await _confirm(tester);
      final at = parsePosition(answers.single!.coordinates)!;
      expect(isServedPosition(at.lat, at.lng), isTrue);
    });

    testWidgets('typing alone still works (FR-15)', (tester) async {
      final answers = await _open(tester);
      await tester.enterText(find.byType(TextField), ' By the school ');
      await _confirm(tester);
      expect(answers.single!.text, 'By the school');
      expect(answers.single!.coordinates, isNull);
    });

    testWidgets('neither a pin nor a text is refused', (tester) async {
      final answers = await _open(tester);
      await _confirm(tester);
      expect(answers, isEmpty);
      expect(find.text('Put a pin on the map or type a location.'), findsOne);
    });

    testWidgets('the pin cannot leave the served area', (tester) async {
      final answers = await _open(tester, coordinates: '32.81199, 35.53000');
      await _press(tester, find.byTooltip('Move the pin north'));
      expect(find.textContaining('outside the area'), findsOne);
      await _confirm(tester);
      expect(answers.single!.coordinates, '32.81199, 35.53000');
    });

    testWidgets('removing the pin leaves the typed text', (tester) async {
      final answers = await _open(
        tester,
        text: 'By the school',
        coordinates: '32.79590, 35.53000',
      );
      await _press(tester, find.text('Remove the pin'));
      await _confirm(tester);
      expect(answers.single!.coordinates, isNull);
      expect(answers.single!.text, 'By the school');
    });

    testWidgets('a map that cannot load leaves typing, keeps the position', (
      tester,
    ) async {
      final answers = await _open(
        tester,
        coordinates: '32.79590, 35.53000',
        broken: true,
      );
      expect(find.textContaining('The map could not be loaded'), findsOne);
      expect(find.byTooltip('Move the pin north'), findsNothing);
      await tester.tapAt(
        tester.getCenter(find.byType(LocationPinMap)) + const Offset(50, 0),
      );
      await tester.pumpAndSettle(const Duration(seconds: 1));
      await tester.enterText(find.byType(TextField), 'By the school');
      await _confirm(tester);
      expect(answers.single!.coordinates, '32.79590, 35.53000');
      expect(answers.single!.text, 'By the school');
    });

    for (final language in [AppLanguage.ar, AppLanguage.he]) {
      testWidgets('west stays on the left in ${language.name} (FR-62)', (
        tester,
      ) async {
        await _open(
          tester,
          coordinates: '32.79590, 35.53000',
          language: language,
        );
        final s = Strings(language);
        expect(
          tester.getCenter(find.byTooltip(s.t('pin.west'))).dx,
          lessThan(tester.getCenter(find.byTooltip(s.t('pin.east'))).dx),
        );
      });
    }

    for (final (size, scale, language) in [
      (const Size(320, 640), 1.0, AppLanguage.en),
      (const Size(375, 700), 1.6, AppLanguage.en),
      (const Size(360, 700), 1.3, AppLanguage.he),
      (const Size(360, 700), 1.3, AppLanguage.ar),
    ]) {
      testWidgets('fits ${size.width.toInt()} x$scale ${language.name}', (
        tester,
      ) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await _open(
          tester,
          coordinates: '32.79590, 35.53000',
          language: language,
        );
        _phone(tester, size);
        await tester.pumpAndSettle();
        await _press(tester, find.text(Strings(language).t('loc.confirm')));
        expect(tester.takeException(), isNull);
      });
    }
  });

  testWidgets('the form opens the map and shows where the position is from', (
    tester,
  ) async {
    _phone(tester, const Size(390, 1600));
    debugMapTiles = () => _Tiles();
    addTearDown(() => debugMapTiles = null);
    final state = createDemoState()..signedIn(demoResident);
    await tester.pumpWidget(FixMyCityApp(state: state));
    await tester.pumpAndSettle();
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .push(
            MaterialPageRoute<void>(builder: (_) => const NewReportScreen()),
          ),
    );
    await tester.pumpAndSettle();
    await _press(tester, find.text('Choose on the map'));
    await _press(tester, find.text('Put a pin in the middle of the map'));
    await _confirm(tester);
    expect(find.byType(SetLocationScreen), findsNothing);
    expect(find.text('Position chosen on the map'), findsOne);
    expect(find.text('Current location detected'), findsNothing);
    expect(find.text('Remove detected position'), findsNothing);
    await _press(tester, find.text('Remove the pin'));
    expect(find.text('Position chosen on the map'), findsNothing);
  });
}
