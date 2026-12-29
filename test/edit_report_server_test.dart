// C-09 between two devices: the resident's phone and the municipal console.
import 'package:fixmycity/data/report_gateway.dart';
import 'package:fixmycity/data/report_repository.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/server/demo_server.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'photo_samples.dart';

ReportDraft _draft(String id, List<ReportPhoto> photos, {String text = ''}) =>
    ReportDraft(
      submissionId: id,
      photos: photos,
      category: ReportCategory.roadAndPotholes,
      locationText: null,
      coordinates: '32.79, 35.53',
      streetOrArea: 'HaGalil Street',
      description: text,
      ai: const AiRecord(),
    );

void main() {
  late DemoServer server;
  late RemoteGateway app;
  late RemoteGateway crm;

  setUp(() async {
    server = DemoServer(log: (_) {});
    await server.start(port: 0, lan: false);
    final base = Uri.parse('http://127.0.0.1:${server.port}');
    app = RemoteGateway(base)..setViewer(demoResident);
    crm = RemoteGateway(base)..setViewer(demoOperator);
    await app.refresh();
    await crm.refresh();
  });

  tearDown(() async {
    app.dispose();
    crm.dispose();
    await server.stop();
  });

  Future<ReportPhoto> upload() => app.uploadPhoto(pngPhoto(), 'image/png');
  Future<int> photoStatus(ReportPhoto photo) async =>
      (await http.get(Uri.parse(app.photoUrl(photo.url!)))).statusCode;

  test('an edit from the app reaches the CRM with its history', () async {
    final sent = await app.submit(
      demoResident,
      _draft('s-1', [samplePhotos.first], text: 'Old text'),
    );
    await app.edit(
      demoResident,
      sent.id,
      _draft('e-1', [samplePhotos.first], text: 'New text'),
    );
    await crm.refresh();
    final inCrm = crm.cache.reportFor(demoOperator, sent.id);
    expect(inCrm.description, 'New text');
    final change = inCrm.history.last.changes.single;
    expect(change.field, EditField.description);
    expect((change.from, change.to), ('Old text', 'New text'));
  });

  test('sending the same edit twice adds one history entry', () async {
    final sent = await app.submit(
      demoResident,
      _draft('s-1', [samplePhotos.first]),
    );
    final edit = _draft('e-1', [samplePhotos.first], text: 'New text');
    await app.edit(demoResident, sent.id, edit);
    final again = await app.edit(demoResident, sent.id, edit);
    expect(again.history, hasLength(2));
  });

  test('the server refuses strangers and reports under review', () async {
    final change = _draft('e-1', [samplePhotos.first]);
    for (final (user, id) in [
      (otherResident, 'R-2'),
      (demoOperator, 'R-2'),
      (demoResident, 'R-1'), // already In Progress
      (demoResident, 'R-none'),
    ]) {
      await expectLater(
        app.edit(user, id, change),
        throwsA(isA<RepoException>()),
        reason: '${user.id} $id',
      );
    }
  });

  group('photos (NFR-V1)', () {
    test('a replaced photo is deleted from the server', () async {
      final old = await upload();
      final next = await upload();
      final sent = await app.submit(demoResident, _draft('s-1', [old]));
      expect(await photoStatus(old), 200);
      await app.edit(demoResident, sent.id, _draft('e-1', [next]));
      expect(await photoStatus(old), 404);
      expect(await photoStatus(next), 200);
    });

    test('a photo another report still shows is kept', () async {
      final shared = await upload();
      final sent = await app.submit(demoResident, _draft('s-1', [shared]));
      await app.submit(demoResident, _draft('s-2', [shared]));
      await app.edit(
        demoResident,
        sent.id,
        _draft('e-1', [samplePhotos.first]),
      );
      expect(await photoStatus(shared), 200);
    });

    test('a refused edit deletes nothing', () async {
      final old = await upload();
      final sent = await app.submit(demoResident, _draft('s-1', [old]));
      await crm.changeStatus(
        demoOperator,
        sent.id,
        seenVersion: sent.version,
        to: ReportStatus.inReview,
      );
      await expectLater(
        app.edit(demoResident, sent.id, _draft('e-1', [samplePhotos.first])),
        throwsA(isA<RepoException>()),
      );
      expect(await photoStatus(old), 200);
    });
  });
}
