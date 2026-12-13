import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a signed-in resident sees the new Home', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final state = createDemoState(now: DateTime(2026, 12, 3, 12))
      ..signedIn(demoResident);
    await tester.pumpWidget(FixMyCityApp(state: state));
    await tester.pumpAndSettle();

    expect(find.textContaining('Dana Levi'), findsWidgets);
    expect(find.text('Report a New Issue'), findsOneWidget);
    for (final tile in [
      'City Reports',
      'My Reports',
      'Statistics',
      'Updates',
    ]) {
      expect(find.text(tile), findsWidgets);
    }
    expect(find.text('My Recent Reports'), findsOneWidget);
    expect(find.textContaining('#FM-'), findsWidgets);

    await tester.tap(find.text('Statistics'));
    await tester.pumpAndSettle();
    expect(find.text('Your reports'), findsOneWidget);
  });

  testWidgets('a guest keeps the original Home', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final state = createDemoState(now: DateTime(2026, 12, 3, 12));
    await tester.pumpWidget(FixMyCityApp(state: state));
    await tester.pumpAndSettle();
    expect(find.text('How it works'), findsOneWidget);
    expect(find.text('My Recent Reports'), findsNothing);
  });
}
