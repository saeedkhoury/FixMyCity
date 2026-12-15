// Opens every main screen at small sizes, large text and in all three
// languages, and fails on any layout error (overflow stripes, clipped labels
// that raise an exception, unbounded constraints).
import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart' show ReportCategory;
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/ui/glass_button.dart';
import 'package:fixmycity/ui/widgets.dart' show AppCard;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Config {
  const _Config(this.name, this.size, this.scale, this.language);
  final String name;
  final Size size;
  final double scale;
  final AppLanguage language;
}

const _phones = [
  _Config('small phone', Size(320, 640), 1, AppLanguage.en),
  _Config('large text', Size(375, 700), 1.6, AppLanguage.en),
  _Config('hebrew', Size(360, 700), 1.3, AppLanguage.he),
  _Config('arabic', Size(360, 700), 1.3, AppLanguage.ar),
];

void _setup(WidgetTester tester, _Config c) {
  tester.view.physicalSize = c.size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = c.scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

final _problems = <String>[];

Future<void> _check(WidgetTester tester, String where) async {
  await tester.pumpAndSettle();
  final e = tester.takeException();
  if (e != null) {
    final text = e is FlutterError
        ? e.toStringDeep().replaceAll('\n', ' ')
        : e.toString();
    _problems.add(
      '$where: ${text.length > 420 ? text.substring(0, 420) : text}',
    );
  }
}

Future<void> _tapText(WidgetTester tester, String text, String where) async {
  final f = find.text(text);
  if (f.evaluate().isEmpty && find.byType(Scaffold).evaluate().isNotEmpty) {
    // Narrow CRM window: the sidebar lives in the drawer.
    final scaffold = tester.state<ScaffoldState>(find.byType(Scaffold).first);
    if (scaffold.hasDrawer) {
      scaffold.openDrawer();
      await tester.pumpAndSettle();
    }
  }
  if (f.evaluate().isEmpty && find.byType(Scrollable).evaluate().isNotEmpty) {
    // Lists build lazily: scroll the label into view first.
    try {
      await tester.scrollUntilVisible(
        f,
        200,
        scrollable: find.byType(Scrollable).first,
      );
    } on StateError {
      // Not in the list: reported below.
    }
  }
  if (f.evaluate().isEmpty) {
    _problems.add('$where: "$text" not found');
    return;
  }
  await tester.pumpAndSettle();
  await tester.ensureVisible(f.last);
  await tester.pumpAndSettle();
  await tester.tap(f.last);
  await _check(tester, where);
}

Future<void> _pop(WidgetTester tester, String where) async {
  await tester.state<NavigatorState>(find.byType(Navigator).last).maybePop();
  await _check(tester, where);
}

Future<void> _scroll(WidgetTester tester, String where) async {
  final list = find.byType(Scrollable);
  if (list.evaluate().isEmpty) return;
  await tester.drag(list.first, const Offset(0, -3000));
  await _check(tester, where);
}

/// Opens the first report on the current screen, visits every pill (tab),
/// scrolls, and opens [actionLabel] if the screen has it.
Future<void> _openFirstReport(
  WidgetTester tester,
  String where, {
  String? actionLabel,
}) async {
  var row = find.textContaining('#FM-');
  if (row.evaluate().isEmpty) row = find.byType(AppCard);
  if (row.evaluate().isEmpty) {
    _problems.add('$where: no report to open');
    return;
  }
  await tester.ensureVisible(row.first);
  await tester.tap(row.first, warnIfMissed: false);
  await _check(tester, '$where open report');
  final pills = find.byType(GlassPill);
  for (var i = 0; i < pills.evaluate().length; i++) {
    await tester.ensureVisible(pills.at(i));
    await tester.tap(pills.at(i), warnIfMissed: false);
    await _check(tester, '$where pill $i');
  }
  await _scroll(tester, '$where scrolled');
  if (actionLabel != null) {
    final a = find.text(actionLabel);
    if (a.evaluate().isNotEmpty) {
      await tester.ensureVisible(a.first);
      await tester.tap(a.first, warnIfMissed: false);
      await _check(tester, '$where action "$actionLabel"');
      await _pop(tester, '$where close action');
    }
  }
}

void main() {
  for (final c in _phones) {
    testWidgets('resident app: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      )..signedIn(demoResident);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, '${c.name} home');
      await _scroll(tester, '${c.name} home bottom');
      for (final key in ['nav.city', 'nav.mine', 'nav.settings', 'nav.new']) {
        await _tapText(tester, s.t(key), '${c.name} $key');
        await _scroll(tester, '${c.name} $key bottom');
        if (key == 'nav.new') {
          // New report screen: scroll through it.
          final list = find.byType(Scrollable);
          if (list.evaluate().isNotEmpty) {
            await tester.drag(list.first, const Offset(0, -2000));
            await _check(tester, '${c.name} new report scrolled');
          }
          await tester
              .state<NavigatorState>(find.byType(Navigator).first)
              .maybePop();
          await _check(tester, '${c.name} back');
        }
      }
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });

    testWidgets('guest + sign-in: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      );
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, '${c.name} guest home');
      await _scroll(tester, '${c.name} guest home bottom');
      await _tapText(tester, s.t('common.signIn'), '${c.name} sign in');
      await _check(tester, '${c.name} sign-in screen');
      // Wrong credentials show the error line; then forgot / create account.
      await _scroll(tester, '${c.name} sign-in bottom');
      await _tapText(tester, s.t('common.signIn'), '${c.name} submit empty');
      await _tapText(tester, s.t('signIn.forgot'), '${c.name} forgot');
      await _tapText(tester, s.t('reset.send'), '${c.name} reset send');
      await _pop(tester, '${c.name} back from reset');
      await _tapText(tester, s.t('signIn.noAccount'), '${c.name} create');
      await _scroll(tester, '${c.name} sign-up bottom');
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });

    testWidgets('deep resident flows: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      )..signedIn(demoResident);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, '${c.name} home');
      // Signed-in Home: statistics sheet, then the City Reports filters.
      await _tapText(tester, s.t('home.tileStats'), '${c.name} stats');
      await _pop(tester, '${c.name} stats back');
      await _tapText(tester, s.t('home.viewAll'), '${c.name} view all');
      await _pop(tester, '${c.name} view all back');
      await _tapText(tester, s.t('nav.city'), '${c.name} city');
      final cityPills = find.byType(GlassPill);
      for (var i = 0; i < cityPills.evaluate().length; i++) {
        await tester.ensureVisible(cityPills.at(i));
        await tester.tap(cityPills.at(i), warnIfMissed: false);
        await _check(tester, '${c.name} city pill $i');
      }
      await _scroll(tester, '${c.name} city bottom');
      await _tapText(tester, s.t('nav.mine'), '${c.name} mine');
      await _openFirstReport(
        tester,
        '${c.name} my report',
        actionLabel: s.t('detail.withdraw'),
      );
      await _pop(tester, '${c.name} back to list');
      await _tapText(tester, s.t('nav.new'), '${c.name} new');
      for (final key in ['new.addPhoto', 'new.chooseCategory']) {
        final f = find.text(s.t(key));
        if (f.evaluate().isNotEmpty) {
          await tester.ensureVisible(f.first);
          await tester.tap(f.first, warnIfMissed: false);
          await _check(tester, '${c.name} $key');
          await _pop(tester, '${c.name} close $key');
        }
      }
      await _scroll(tester, '${c.name} new form bottom');
      await _tapText(tester, s.t('new.submit'), '${c.name} submit empty');
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });

    testWidgets('deep operator flows: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      )..signedIn(demoOperator);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, '${c.name} operator list');
      await _openFirstReport(
        tester,
        '${c.name} operator report',
        actionLabel: s.t('op.update'),
      );
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });

    testWidgets('operator app: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      )..signedIn(demoOperator);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, '${c.name} operator list');
      for (final key in ['nav.city', 'nav.settings', 'nav.operator']) {
        await _tapText(tester, s.t(key), '${c.name} op $key');
        await _scroll(tester, '${c.name} op $key bottom');
      }
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });
  }

  for (final c in const [
    _Config('journey en', Size(320, 640), 1.6, AppLanguage.en),
    _Config('journey he', Size(320, 640), 1.4, AppLanguage.he),
    _Config('journey ar', Size(320, 640), 1.4, AppLanguage.ar),
  ]) {
    testWidgets('full new-report journey: ${c.name}', (tester) async {
      _problems.clear();
      _setup(tester, c);
      final state = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: c.language,
      )..signedIn(demoResident);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await _check(tester, 'home');
      await _tapText(tester, s.t('nav.new'), 'new');
      await _tapText(tester, '+ ${s.t('new.addPhoto')}', 'add photo');
      await _tapText(
        tester,
        s.category(ReportCategory.roadAndPotholes),
        'pick sample',
      );
      await _tapText(tester, s.t('ai.accept'), 'accept consent');
      await tester.pump(const Duration(seconds: 2));
      await _check(tester, 'ai suggestion');
      final accept = find.text(s.t('new.accept'));
      if (accept.evaluate().isNotEmpty) {
        await tester.ensureVisible(accept.first);
        await tester.pumpAndSettle();
        await tester.tap(accept.first, warnIfMissed: false);
        await _check(tester, 'accept ai');
      }
      await _tapText(tester, s.t('new.useCurrent'), 'location');
      await tester.pump(const Duration(seconds: 1));
      await _check(tester, 'location detected');
      await _tapText(tester, s.t('new.submit'), 'submit');
      await _scroll(tester, 'submitted bottom');
      expect(find.text(s.t('done.heading')), findsOneWidget);
      expect(_problems, isEmpty, reason: _problems.join('\n'));
    });
  }

  const crmSizes = [
    Size(1440, 900),
    Size(1280, 720),
    Size(1100, 800),
    Size(1024, 640),
    Size(820, 1000),
  ];
  for (final size in crmSizes) {
    for (final lang in AppLanguage.values) {
      testWidgets('CRM ${size.width.toInt()} ${lang.name}', (tester) async {
        _problems.clear();
        _setup(tester, _Config('crm', size, 1, lang));
        final state = createDemoState(
          now: DateTime(2026, 12, 3, 12),
          language: lang,
        )..signedIn(demoOperator);
        final s = state.strings;
        await tester.pumpWidget(CrmApp(state: state));
        await _check(tester, 'crm start');
        for (final key in [
          'crm.nav.queue',
          'crm.nav.map',
          'crm.nav.duplicates',
          'crm.nav.analytics',
          'crm.nav.categories',
          'crm.nav.users',
          'crm.nav.settings',
          'crm.nav.dashboard',
        ]) {
          if (find.text(s.t(key)).evaluate().isEmpty) {
            // Narrow window: the sidebar lives in the drawer.
            tester
                .state<ScaffoldState>(find.byType(Scaffold).first)
                .openDrawer();
            await tester.pumpAndSettle();
          }
          await _tapText(tester, s.t(key), 'crm $key');
          await _scroll(tester, 'crm $key bottom');
        }
        expect(_problems, isEmpty, reason: _problems.join('\n'));
      });
    }
  }

  for (final size in const [
    Size(1440, 900),
    Size(1280, 720),
    Size(1024, 640),
  ]) {
    for (final lang in AppLanguage.values) {
      testWidgets('CRM deep ${size.width.toInt()} ${lang.name}', (
        tester,
      ) async {
        _problems.clear();
        _setup(tester, _Config('crm', size, 1, lang));
        final state = createDemoState(
          now: DateTime(2026, 12, 3, 12),
          language: lang,
        )..signedIn(demoOperator);
        final s = state.strings;
        await tester.pumpWidget(CrmApp(state: state));
        await _check(tester, 'crm start');
        await _tapText(tester, s.t('crm.nav.queue'), 'crm queue');
        // Queue filters.
        final pills = find.byType(GlassPill);
        for (var i = 0; i < pills.evaluate().length; i++) {
          await tester.tap(pills.at(i), warnIfMissed: false);
          await _check(tester, 'crm queue pill $i');
        }
        await _openFirstReport(
          tester,
          'crm report',
          actionLabel: s.t('crm.updateStatus'),
        );
        await _tapText(tester, s.t('crm.nav.map'), 'crm map');
        await _scroll(tester, 'crm map bottom');
        await _tapText(tester, s.t('crm.nav.duplicates'), 'crm duplicates');
        await _scroll(tester, 'crm duplicates bottom');
        expect(_problems, isEmpty, reason: _problems.join('\n'));
      });
    }
  }
}
