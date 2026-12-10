import 'package:flutter/material.dart';

import 'app.dart';
import 'data/demo_port.dart';
import 'crm/crm_app.dart';
import 'l10n/strings.dart';

/// Entry point of the municipal CRM web console. It needs the demo server:
/// served from it at /crm/, or pointed at it with
/// `--dart-define=DEMO_SERVER=http://localhost:8080`.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final device = WidgetsBinding.instance.platformDispatcher.locale;
  final server =
      demoServerAddress() ?? Uri.parse('http://localhost:$demoServerPort');
  runApp(
    CrmApp(
      state: createRemoteState(
        server,
        language: AppLanguage.fromDevice(device),
      ),
    ),
  );
}
