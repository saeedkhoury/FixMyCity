/// What the city map of the CRM and the pin map of the app share: the street
/// map pictures (OpenStreetMap, no key or billing) and the map buttons.
library;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../domain/service_area.dart';
import 'theme.dart';

/// Touch target of a marker or map button (48dp).
const double mapHitSize = 48;

/// Public OpenStreetMap tiles. Fine for the demo and small pilots; a real
/// roll-out should point this at a paid or self-hosted tile server.
const String mapTileUrl = String.fromEnvironment(
  'MAP_TILES',
  defaultValue: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
);

/// Tests set this so that no picture is asked for over the network.
@visibleForTesting
TileProvider Function()? debugMapTiles;

LatLngBounds boundsOf(ServiceArea a) =>
    LatLngBounds(LatLng(a.minLat, a.minLng), LatLng(a.maxLat, a.maxLng));

/// The street map pictures, with the user agent OpenStreetMap asks for.
TileLayer streetTiles({ErrorTileCallBack? onError, TileBuilder? tileBuilder}) =>
    TileLayer(
      urlTemplate: mapTileUrl,
      userAgentPackageName: 'com.example.fixmycity',
      tileProvider: debugMapTiles?.call(),
      errorTileCallback: onError,
      tileBuilder: tileBuilder,
    );

/// The credit OpenStreetMap requires on every map.
Widget mapCredit() =>
    SimpleAttributionLayer.singleLink(text: '© OpenStreetMap');

class MapButton extends StatelessWidget {
  const MapButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: Material(
      color: Colors.white,
      elevation: 2,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(
          width: mapHitSize,
          height: mapHitSize,
          child: Icon(icon, size: 20, color: Palette.text),
        ),
      ),
    ),
  );
}
