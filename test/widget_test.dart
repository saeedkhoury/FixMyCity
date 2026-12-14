import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<AppState> _launch(WidgetTester tester, {AppLanguage? language}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final state = createDemoState(
    now: DateTime(2026, 12, 3, 12),
    language: language,
  );
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

Future<void> _signIn(WidgetTester tester, {required bool operator}) async {
  final fields = find.byType(TextField);
  await tester.enterText(
    fields.at(0),
    operator ? demoOperatorEmail : demoResidentEmail,
  );
  await tester.enterText(
    fields.at(1),
    operator ? demoOperatorPassword : demoResidentPassword,
  );
  await _tap(tester, find.widgetWithText(InkWell, 'Sign In').last);
}

void main() {
  testWidgets('a Guest sees Home with the notice and categories (FR-65, '
      'FR-71)', (tester) async {
    await _launch(tester);
    expect(find.text('Course project: a simulated municipality.'), findsOne);
    await tester.scrollUntilVisible(
      find.text('Waste and illegal dumping'),
      200,
    );
    expect(find.text('Waste and illegal dumping'), findsOne);
    expect(find.text('My Reports'), findsOne);
  });

  testWidgets('a Guest pressing New goes to Sign In first (FR-66)', (
    tester,
  ) async {
    await _launch(tester);
    await _tap(tester, find.text('New'));
    expect(find.text('Demo accounts (synthetic data)'), findsOne);
  });

  testWidgets('the photo chooser fits a small phone with large text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(750, 1334);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final state = createDemoState(now: DateTime(2026, 12, 3, 12))
      ..signedIn(demoResident);
    await tester.pumpWidget(FixMyCityApp(state: state));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New').last);
    await tester.pumpAndSettle();
    await _tap(tester, find.text('+ Add photo'));
    expect(find.text('Road and potholes'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a Resident submits a report with the AI suggestion', (
    tester,
  ) async {
    final state = await _launch(tester);
    await _tap(tester, find.text('New'));
    await _signIn(tester, operator: false);
    expect(find.text('New Report'), findsWidgets);

    await _tap(tester, find.text('+ Add photo'));
    await _tap(tester, find.text('Road and potholes'));
    // FR-23: the explanation comes before the first analysis.
    expect(find.text('Before the first analysis'), findsOne);
    await _tap(tester, find.text('Accept'));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('AI Suggestion'), findsOne);
    await _tap(tester, find.widgetWithText(InkWell, 'Accept'));

    await _tap(tester, find.text('Use current location'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Current location detected'), findsOne);

    await _tap(tester, find.widgetWithText(InkWell, 'Submit'));
    expect(find.text('Your report was submitted'), findsOne);
    expect(state.repository.myReports(state.user!), hasLength(4));
    expect(state.repository.myReports(state.user!).first.ai.accepted, isTrue);
  });

  testWidgets('submitting an empty form names each missing item (FR-17)', (
    tester,
  ) async {
    await _launch(tester);
    await _tap(tester, find.text('New'));
    await _signIn(tester, operator: false);
    await _tap(tester, find.widgetWithText(InkWell, 'Submit'));
    for (final message in [
      'Enter the public street or area.',
      'Set a location.',
      'Choose a category.',
      'Add at least one photo.',
    ]) {
      await tester.scrollUntilVisible(
        find.text(message),
        -150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(message), findsOne);
    }
  });

  testWidgets('leaving New Report with unsent content asks first (AC-13.5)', (
    tester,
  ) async {
    await _launch(tester);
    await _tap(tester, find.text('New'));
    await _signIn(tester, operator: false);

    // An empty form can be left without a question.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Leave without submitting?'), findsNothing);
    expect(find.text('New Report'), findsNothing);

    // With something typed, a warning appears and the Resident can stay.
    await _tap(tester, find.text('New'));
    await tester.enterText(find.byType(TextField).last, 'Broken pavement');
    await tester.pump(); // let the form rebuild
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Leave without submitting?'), findsOne);
    await _tap(tester, find.text('Stay'));
    expect(find.text('Leave without submitting?'), findsNothing);
    expect(find.text('New Report'), findsWidgets);

    // Confirming leaves the form.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Leave'));
    expect(find.text('New Report'), findsNothing);
  });

  testWidgets('an Operator moves a report to In Review (FR-46)', (
    tester,
  ) async {
    final state = await _launch(tester);
    await _tap(tester, find.text('Sign In').first);
    await _signIn(tester, operator: true);
    expect(find.text('Operator Reports'), findsWidgets);

    int countInReview() => state.repository
        .allReports(state.user!)
        .where((r) => r.status.name == 'inReview')
        .length;
    final before = countInReview();
    await _tap(tester, find.text('Streetlights'));
    await _tap(tester, find.text('Update status'));
    await _tap(tester, find.text('In Review'));
    await _tap(tester, find.widgetWithText(InkWell, 'Save'));
    // The first Streetlights row moved from Submitted to In Review.
    final inReview = state.repository
        .allReports(state.user!)
        .where((r) => r.status.name == 'inReview')
        .length;
    expect(inReview, before + 1);

    state.signOut();
    await tester.pumpAndSettle();
    expect(find.text('Course project: a simulated municipality.'), findsOne);
  });

  testWidgets('Arabic lays the app out right to left (FR-62)', (tester) async {
    await _launch(tester, language: AppLanguage.ar);
    final context = tester.element(find.byType(Scaffold).first);
    expect(Directionality.of(context), TextDirection.rtl);
    await tester.scrollUntilVisible(find.text('الطرق والحفر'), 200);
    expect(find.text('الطرق والحفر'), findsOne);
  });
}
