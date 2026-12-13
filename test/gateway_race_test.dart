import 'dart:async';

import 'package:fixmycity/data/report_gateway.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/server/demo_server.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

/// Holds the answer of the next state poll until [release] is called, so a
/// poll can be made to arrive after a write that started later.
class _HoldingClient extends http.BaseClient {
  _HoldingClient() : _inner = http.Client();
  final http.Client _inner;
  Completer<void>? _gate;
  Completer<void>? _held;
  final answered = Completer<void>();

  void hold() => _gate = Completer<void>();
  void release() => _held?.complete();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final gate = _gate;
    final isPoll = request.method == 'GET' && request.url.path == '/api/state';
    final response = await _inner.send(request);
    if (gate != null && isPoll) {
      _gate = null;
      _held = gate;
      // The server has answered with the state as it was; deliver it late.
      final bytes = await response.stream.toBytes();
      if (!answered.isCompleted) answered.complete();
      await gate.future;
      return http.StreamedResponse(
        Stream.value(bytes),
        response.statusCode,
        headers: response.headers,
        request: request,
      );
    }
    return response;
  }
}

void main() {
  test('a poll that is older than our own write cannot remove it', () async {
    final server = DemoServer(log: (_) {});
    await server.start(port: 0, lan: false);
    final client = _HoldingClient();
    final app = RemoteGateway(
      Uri.parse('http://127.0.0.1:${server.port}'),
      client: client,
    )..setViewer(demoResident);
    addTearDown(() async {
      app.dispose();
      await server.stop();
    });
    await app.refresh();
    // Something changes on the server, so the held poll carries a full
    // snapshot (not "unchanged") that does not yet contain our new report.
    final crm = RemoteGateway(
      Uri.parse('http://127.0.0.1:${server.port}'),
      client: http.Client(),
    )..setViewer(demoOperator);
    addTearDown(crm.dispose);
    await crm.refresh();
    await crm.changeStatus(
      demoOperator,
      'R-2',
      seenVersion: crm.cache.reportFor(demoOperator, 'R-2').version,
      to: ReportStatus.inReview,
    );

    client.hold();
    final poll = app.refresh(); // starts before the write...
    await client.answered.future; // ...and has the old state in hand

    final sent = await app.submit(
      demoResident,
      ReportDraft(
        submissionId: 'race-1',
        photos: [samplePhotos.first],
        category: ReportCategory.roadAndPotholes,
        locationText: null,
        coordinates: '32.79, 35.53',
        streetOrArea: 'HaGalil Street',
        description: 'Pothole.',
        ai: const AiRecord(),
      ),
    );
    client.release();
    await poll; // the old answer is discarded and the state asked again

    expect(
      app.cache.myReports(demoResident).map((r) => r.id),
      contains(sent.id),
    );
  });
}
