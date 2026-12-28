/// The FixMyCity MVP app: wires the in-memory services, the language with
/// right-to-left support (FR-61 to FR-64) and the role-based shell.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/ai_service.dart';
import 'data/auth_service.dart';
import 'data/demo_port.dart';
import 'data/report_gateway.dart';
import 'data/report_repository.dart';
import 'data/seed_data.dart';
import 'l10n/strings.dart';
import 'state/app_state.dart';
import 'ui/screens/shell.dart';
import 'ui/theme.dart';

/// Builds the demo state with synthetic data. The demo Resident has seen
/// every change except the last one on R-1, so My Reports shows one
/// "Updated" marker (MK-02).
AppState createDemoState({DateTime? now, AppLanguage? language}) {
  final clockNow = now ?? DateTime.now();
  return AppState(
    gateway: LocalGateway(ReportRepository(seed: seedReports(clockNow))),
    auth: AuthService(seedAccounts()),
    ai: AiGuard(SimulatedAiService()),
    language: language ?? AppLanguage.en,
    seenStatusCounts: const {'R-1': 2, 'R-2': 1, 'R-3': 3},
  );
}

/// The same app, synced with the demo server at [server] (CRM demo).
AppState createRemoteState(Uri server, {AppLanguage? language}) {
  final gateway = RemoteGateway(server)..start();
  return AppState(
    gateway: gateway,
    auth: AuthService(seedAccounts()),
    ai: AiGuard(SimulatedAiService()),
    language: language ?? AppLanguage.en,
    seenStatusCounts: const {'R-1': 2, 'R-2': 1, 'R-3': 3},
    useDemoPosition: false,
  );
}

/// Which demo server to use, if any: `--dart-define=DEMO_SERVER=http://…`,
/// or the page's own address when the web app is served by the demo server.
/// Where the demo server is, so the app and the CRM always share one data
/// set: `--dart-define=DEMO_SERVER=http://<laptop-ip>:8091` wins (needed on
/// a real phone); the web builds use the address they were served from; a
/// simulator or desktop build uses this computer (the Android emulator's
/// alias for it). Null only for a web page not served by the demo server.
Uri? demoServerAddress() {
  const defined = String.fromEnvironment('DEMO_SERVER');
  if (defined.isNotEmpty) return Uri.parse(defined);
  if (kIsWeb) {
    final base = Uri.base;
    final servedByDemo =
        base.scheme.startsWith('http') &&
        (base.path.startsWith('/app') || base.path.startsWith('/crm'));
    return servedByDemo
        ? base.replace(path: '/', query: '', fragment: '')
        : null;
  }
  final host = defaultTargetPlatform == TargetPlatform.android
      ? '10.0.2.2'
      : 'localhost';
  return Uri.parse('http://$host:$demoServerPort');
}

class FixMyCityApp extends StatefulWidget {
  const FixMyCityApp({super.key, required this.state});
  final AppState state;

  @override
  State<FixMyCityApp> createState() => _FixMyCityAppState();
}

class _FixMyCityAppState extends State<FixMyCityApp> {
  final _navigator = GlobalKey<NavigatorState>();
  bool _wasSignedIn = false;

  AppState get state => widget.state;

  @override
  void initState() {
    super.initState();
    state.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    state.removeListener(_onStateChanged);
    super.dispose();
  }

  /// FR-03: signing out returns to Home; no private screen stays open.
  void _onStateChanged() {
    final signedIn = !state.isGuest;
    if (_wasSignedIn && !signedIn) {
      _navigator.currentState?.popUntil((route) => route.isFirst);
    }
    _wasSignedIn = signedIn;
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) => MaterialApp(
          navigatorKey: _navigator,
          title: 'FixMyCity',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(),
          locale: state.language.locale,
          supportedLocales: [for (final l in AppLanguage.values) l.locale],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: const RootShell(),
        ),
      ),
    );
  }
}
