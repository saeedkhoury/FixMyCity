import 'package:fixmycity/ui/glass_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child, {bool reduceMotion = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Scaffold(body: Center(child: child)),
  ),
);

double _scale(WidgetTester tester) => tester
    .widget<AnimatedScale>(
      find.descendant(
        of: find.byType(GlassPill),
        matching: find.byType(AnimatedScale),
      ),
    )
    .scale;

void main() {
  testWidgets('a glass pill selects on tap and is a 48dp target', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      _host(
        GlassPill(label: 'Active', selected: false, onSelected: () => taps++),
      ),
    );
    expect(
      tester.getSize(find.byType(GlassPill)).height,
      greaterThanOrEqualTo(48),
    );
    await tester.tap(find.text('Active'));
    expect(taps, 1);
  });

  testWidgets('the pill dips while pressed and springs back', (tester) async {
    await tester.pumpWidget(
      _host(GlassPill(label: 'All', selected: true, onSelected: () {})),
    );
    final press = await tester.startGesture(tester.getCenter(find.text('All')));
    await tester.pump(const Duration(milliseconds: 120));
    expect(_scale(tester), lessThan(1));
    await press.up();
    await tester.pumpAndSettle();
    expect(_scale(tester), 1);
  });

  testWidgets('Reduce Motion keeps the pill still', (tester) async {
    await tester.pumpWidget(
      _host(
        GlassPill(label: 'All', selected: true, onSelected: () {}),
        reduceMotion: true,
      ),
    );
    final press = await tester.startGesture(tester.getCenter(find.text('All')));
    await tester.pump(const Duration(milliseconds: 120));
    expect(_scale(tester), 1);
    await press.up();
  });
}
