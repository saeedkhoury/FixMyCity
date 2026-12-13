import 'package:fixmycity/ui/glass_controls.dart';
import 'package:fixmycity/ui/glass_nav_bar.dart';
import 'package:fixmycity/ui/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child, {TextDirection dir = TextDirection.ltr}) =>
    MaterialApp(
      home: Directionality(
        textDirection: dir,
        child: Scaffold(
          body: Center(child: SizedBox(width: 300, child: child)),
        ),
      ),
    );

class _Seg extends StatefulWidget {
  const _Seg({required this.log});
  final List<String> log;
  @override
  State<_Seg> createState() => _SegState();
}

class _SegState extends State<_Seg> {
  String value = 'a';
  @override
  Widget build(BuildContext context) => GlassSegmented<String>(
    values: const ['a', 'b', 'c'],
    labelOf: (v) => v.toUpperCase(),
    selected: value,
    onChanged: (v) {
      widget.log.add(v);
      setState(() => value = v);
    },
  );
}

void main() {
  test('segmentAt clamps to the ends', () {
    expect(segmentAt(-5, 100, 3), 0);
    expect(segmentAt(150, 100, 3), 1);
    expect(segmentAt(999, 100, 3), 2);
  });

  group('GlassSegmented', () {
    testWidgets('a tap selects that segment', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(_host(_Seg(log: log)));
      await tester.tap(find.text('C'));
      await tester.pumpAndSettle();
      expect(log, ['c']);
    });

    testWidgets('dragging the lens selects on release, once', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(_host(_Seg(log: log)));
      final g = await tester.startGesture(tester.getCenter(find.text('A')));
      await g.moveTo(tester.getCenter(find.text('B')));
      await g.moveTo(tester.getCenter(find.text('C')));
      expect(log, isEmpty, reason: 'nothing is chosen until release');
      await g.up();
      await tester.pumpAndSettle();
      expect(log, ['c']);
    });

    testWidgets('mirrors in right-to-left', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(_host(_Seg(log: log), dir: TextDirection.rtl));
      // In RTL the first segment is at the right edge.
      expect(
        tester.getCenter(find.text('A')).dx,
        greaterThan(tester.getCenter(find.text('C')).dx),
      );
      await tester.tap(find.text('B'));
      await tester.pumpAndSettle();
      expect(log, ['b']);
    });

    testWidgets('segments are at least 48dp tall and say which is chosen', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_host(_Seg(log: [])));
      expect(tester.getSize(find.text('A')).height, lessThanOrEqualTo(48));
      expect(
        tester.getSemantics(find.text('A')),
        matchesSemantics(
          label: 'A',
          isButton: true,
          isSelected: true,
          hasSelectedState: true,
          hasTapAction: true,
          hasEnabledState: false,
        ),
      );
      handle.dispose();
    });
  });

  group('GlassSwitch', () {
    Widget sw(List<bool> log, {bool value = false}) => _host(
      StatefulBuilder(
        builder: (context, set) => GlassSwitch(
          value: value,
          onChanged: (v) {
            log.add(v);
            value = v;
            set(() {});
          },
        ),
      ),
    );

    testWidgets('a tap toggles', (tester) async {
      final log = <bool>[];
      await tester.pumpWidget(sw(log));
      await tester.tap(find.byType(GlassSwitch));
      await tester.pumpAndSettle();
      expect(log, [true]);
      await tester.tap(find.byType(GlassSwitch));
      await tester.pumpAndSettle();
      expect(log, [true, false]);
    });

    testWidgets('dragging the thumb across turns it on', (tester) async {
      final log = <bool>[];
      await tester.pumpWidget(sw(log));
      await tester.drag(find.byType(GlassSwitch), const Offset(60, 0));
      await tester.pumpAndSettle();
      expect(log, [true]);
    });

    testWidgets('a short drag that ends near the start does not toggle', (
      tester,
    ) async {
      final log = <bool>[];
      await tester.pumpWidget(sw(log));
      await tester.drag(find.byType(GlassSwitch), const Offset(22, 0));
      await tester.pumpAndSettle();
      expect(log, isEmpty);
    });

    testWidgets('dragging toward the end turns it on in RTL too', (
      tester,
    ) async {
      final log = <bool>[];
      await tester.pumpWidget(
        _host(
          GlassSwitch(value: false, onChanged: log.add),
          dir: TextDirection.rtl,
        ),
      );
      // In RTL the "on" end is on the left.
      await tester.drag(find.byType(GlassSwitch), const Offset(-60, 0));
      await tester.pumpAndSettle();
      expect(log, [true]);
    });

    testWidgets('a disabled switch ignores taps and is 48dp tall', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(const GlassSwitch(value: false, onChanged: null)),
      );
      expect(tester.getSize(find.byType(GlassSwitch)).height, 48);
      await tester.tap(find.byType(GlassSwitch));
      await tester.pumpAndSettle();
    });

    testWidgets('the tile reports toggled state to screen readers', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _host(
          GlassSwitchTile(
            title: 'AI help',
            subtitle: 'hint',
            value: true,
            onChanged: (_) {},
          ),
        ),
      );
      expect(
        tester.getSemantics(find.byType(GlassSwitchTile)),
        matchesSemantics(
          label: 'AI help',
          hint: 'hint',
          hasToggledState: true,
          isToggled: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
    });
  });

  group('GlassNavBar drag', () {
    Widget bar(List<int> log, {Set<int> inert = const {}}) => MaterialApp(
      home: Scaffold(
        bottomNavigationBar: GlassNavBar(
          selectedSlot: 0,
          inertSlots: inert,
          onSlotSelected: log.add,
          slots: [
            for (var i = 0; i < 4; i++) SizedBox(key: Key('s$i'), height: 60),
          ],
        ),
      ),
    );

    testWidgets('dragging the lens onto a slot selects it on release', (
      tester,
    ) async {
      final log = <int>[];
      await tester.pumpWidget(bar(log));
      final g = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('s0'))),
      );
      await g.moveTo(tester.getCenter(find.byKey(const Key('s2'))));
      expect(log, isEmpty);
      await g.up();
      await tester.pumpAndSettle();
      expect(log, [2]);
    });

    testWidgets('the lens cannot land on an inert slot', (tester) async {
      final log = <int>[];
      await tester.pumpWidget(bar(log, inert: {2}));
      final g = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('s0'))),
      );
      await g.moveTo(tester.getCenter(find.byKey(const Key('s2'))));
      await g.up();
      await tester.pumpAndSettle();
      expect(log, isEmpty);
    });
  });

  testWidgets('a tappable card dips while pressed and springs back', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(AppCard(onTap: () {}, child: const Text('card'))),
    );
    double scale() => tester
        .widget<AnimatedScale>(
          find.descendant(
            of: find.byType(AppCard),
            matching: find.byType(AnimatedScale),
          ),
        )
        .scale;
    expect(scale(), 1);
    final g = await tester.startGesture(tester.getCenter(find.text('card')));
    await tester.pump(const Duration(milliseconds: 150));
    expect(scale(), lessThan(1));
    await g.up();
    await tester.pumpAndSettle();
    expect(scale(), 1);
  });

  testWidgets('Reduce Motion keeps the controls still', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: Center(child: GlassSwitch(value: false, onChanged: (_) {})),
          ),
        ),
      ),
    );
    final g = await tester.startGesture(
      tester.getCenter(find.byType(GlassSwitch)),
    );
    await tester.pump();
    final thumb = find.descendant(
      of: find.byType(GlassSwitch),
      matching: find.byType(AnimatedContainer),
    );
    expect(tester.getSize(thumb).width, 30, reason: 'no stretch');
    await g.up();
  });
}
