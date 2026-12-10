import 'package:fixmycity/app.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:fixmycity/ui/sync_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a device-only app says it is not connected to the CRM', (
    tester,
  ) async {
    final state = createDemoState(now: DateTime(2026, 12, 3, 12));
    await tester.pumpWidget(
      AppScope(
        state: state,
        child: const MaterialApp(home: SyncNoticeFrame(child: Text('content'))),
      ),
    );
    expect(state.gateway.isShared, isFalse);
    expect(find.text('content'), findsOneWidget);
    expect(find.byIcon(Icons.sync_problem), findsOneWidget);
  });
}
