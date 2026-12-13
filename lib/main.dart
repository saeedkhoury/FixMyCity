import 'package:flutter/widgets.dart';

import 'app.dart';
import 'l10n/strings.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final device = WidgetsBinding.instance.platformDispatcher.locale;
  // FR-07: first launch uses the device language when supported.
  final language = AppLanguage.fromDevice(device);
  final server = demoServerAddress();
  // With the demo server the app is synced with the municipal CRM;
  // without it, everything stays in memory on this device.
  runApp(
    FixMyCityApp(
      state: server == null
          ? createDemoState(language: language)
          : createRemoteState(server, language: language),
    ),
  );
}
