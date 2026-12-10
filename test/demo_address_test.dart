import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/demo_port.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a non-web build looks for the demo server, so it always syncs', () {
    final server = demoServerAddress();
    expect(server, isNotNull);
    expect(server!.port, demoServerPort);
    expect(server.scheme, 'http');
  });
}
