import 'package:fixmycity/ui/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app({required bool reduceMotion}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: const Scaffold(body: EntranceFade(index: 3, child: Text('hello'))),
  ),
);

double _opacity(WidgetTester tester) => tester
    .widget<Opacity>(
      find.ancestor(of: find.text('hello'), matching: find.byType(Opacity)),
    )
    .opacity;

void main() {
  testWidgets('content fades in step by step', (tester) async {
    await tester.pumpWidget(_app(reduceMotion: false));
    expect(_opacity(tester), lessThan(1));
    await tester.pumpAndSettle();
    expect(_opacity(tester), 1);
  });

  testWidgets('Reduce Motion shows content at once', (tester) async {
    await tester.pumpWidget(_app(reduceMotion: true));
    expect(find.byType(Opacity), findsNothing);
    expect(find.text('hello'), findsOneWidget);
  });
}
