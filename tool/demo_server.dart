// Starts the FixMyCity demo server. Usage (from the project folder):
//   dart run tool/demo_server.dart [--port 8091] [--local]
// --local listens on this computer only; by default phones on the same
// Wi-Fi can reach it too. Build the web apps first with tool/demo.sh.
import 'dart:io';

import 'package:fixmycity/data/demo_port.dart';
import 'package:fixmycity/server/demo_server.dart';

Future<void> main(List<String> args) async {
  final portIndex = args.indexOf('--port');
  final port = portIndex >= 0 && portIndex + 1 < args.length
      ? int.parse(args[portIndex + 1])
      : demoServerPort;
  final lan = !args.contains('--local');
  final server = DemoServer(webRoot: 'build/demo');
  await server.start(port: port, lan: lan);

  stdout.writeln('FixMyCity demo server on port $port');
  stdout.writeln('  Resident app:  http://localhost:$port/app/');
  stdout.writeln('  Municipal CRM: http://localhost:$port/crm/');
  if (lan) {
    for (final interface in await NetworkInterface.list()) {
      for (final address in interface.addresses) {
        if (address.type == InternetAddressType.IPv4 && !address.isLoopback) {
          stdout.writeln(
            '  On a phone:    http://${address.address}:$port/app/',
          );
        }
      }
    }
  }
  stdout.writeln('Press Ctrl+C to stop. Data is kept in memory only.');
}
