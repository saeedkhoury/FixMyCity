/// A map with one pin for the position of a report (FR-21). A tap places the
/// pin and the map follows it, and [PinMapController] moves it with buttons,
/// so no action needs a dragging gesture (NFR-A11).
library;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../domain/service_area.dart';
import '../state/app_state.dart';
import 'map_parts.dart';
import 'theme.dart';

const double _pinSize = 44;
const double _minZoom = 12;
const double _maxZoom = 18;
const double _pinZoom = 16;

/// One press of an arrow moves the pin this many screen pixels, so zooming
/// in makes the steps smaller.
const double _stepPixels = 24;

/// The four directions, as a movement on the screen.
enum PinStep {
  north(Offset(0, -_stepPixels)),
  west(Offset(-_stepPixels, 0)),
  east(Offset(_stepPixels, 0)),
  south(Offset(0, _stepPixels));

  const PinStep(this.offset);
  final Offset offset;
}

/// Where the pin is, and why the last try to place it was refused.
class PinMapController extends ChangeNotifier {
  PinMapController({this._coordinates});

  final MapController _map = MapController();
  String? _coordinates;
  bool _refused = false;
  bool _failed = false;

  /// As stored with the report, or null without a pin.
  String? get coordinates => _coordinates;

  /// The last place was outside the served area; the pin did not move.
  bool get refused => _refused;

  /// The street map did not load: placing a pin on an empty map would be a
  /// guess, so only typing is left (EXT-8).
  bool get failed => _failed;

  LatLng? get _point {
    final at = parsePosition(_coordinates);
    return at == null ? null : LatLng(at.lat, at.lng);
  }

  void placeInMiddle() => _place(_map.camera.center);

  void move(PinStep step) {
    final from = _point;
    if (from == null) return;
    final camera = _map.camera;
    _place(
      camera.screenOffsetToLatLng(
        camera.latLngToScreenOffset(from) + step.offset,
      ),
    );
  }

  void remove() {
    _coordinates = null;
    _refused = false;
    notifyListeners();
  }

  void _place(LatLng at) {
    if (_failed) return;
    _refused = !isServedPosition(at.latitude, at.longitude);
    if (!_refused) {
      _coordinates = formatPosition(at.latitude, at.longitude);
      // The map follows the pin, so every place can be reached by tapping.
      _map.move(at, _map.camera.zoom);
    }
    notifyListeners();
  }

  void _zoomBy(double delta) => _map.move(
    _map.camera.center,
    (_map.camera.zoom + delta).clamp(_minZoom, _maxZoom),
  );

  void _setFailed(bool failed) {
    if (_failed == failed) return;
    _failed = failed;
    notifyListeners();
  }

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }
}

class LocationPinMap extends StatefulWidget {
  const LocationPinMap({super.key, required this.controller});
  final PinMapController controller;

  @override
  State<LocationPinMap> createState() => _LocationPinMapState();
}

class _LocationPinMapState extends State<LocationPinMap> {
  /// At least one picture arrived, so a missing one is only a gap.
  bool _anyPicture = false;

  PinMapController get _pin => widget.controller;

  /// A picture can fail or arrive while the map is being built.
  void _report({required bool failed}) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _pin._setFailed(failed);
      });

  void _onTileError(TileImage tile, Object error, StackTrace? stack) {
    if (_anyPicture) return;
    _report(failed: true);
    WidgetsBinding.instance.scheduleFrame();
  }

  Widget _tile(BuildContext context, Widget child, TileImage tile) {
    if (!_anyPicture && tile.imageInfo != null && !tile.loadError) {
      _anyPicture = true;
      _report(failed: false);
    }
    return child;
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final bounds = boundsOf(serviceAreas.first);
    final start = _pin._point;
    return Stack(
      children: [
        Semantics(
          label: s.t('pin.map'),
          child: FlutterMap(
            mapController: _pin._map,
            options: MapOptions(
              initialCenter: start ?? bounds.center,
              initialZoom: _pinZoom,
              initialCameraFit: start != null
                  ? null
                  : CameraFit.bounds(
                      bounds: bounds,
                      padding: const EdgeInsets.all(8),
                    ),
              cameraConstraint: CameraConstraint.containCenter(bounds: bounds),
              minZoom: _minZoom,
              maxZoom: _maxZoom,
              // North stays up, so the arrow buttons mean what they say.
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
              onTap: (_, at) => _pin._place(at),
            ),
            children: [
              streetTiles(onError: _onTileError, tileBuilder: _tile),
              ListenableBuilder(
                listenable: _pin,
                builder: (context, _) => MarkerLayer(
                  markers: [
                    if (_pin._point case final at?)
                      Marker(
                        point: at,
                        width: _pinSize,
                        height: _pinSize,
                        alignment: Alignment.topCenter,
                        child: const IgnorePointer(
                          child: Icon(
                            Icons.location_on,
                            size: _pinSize,
                            color: Palette.blue,
                            shadows: [
                              Shadow(color: Colors.black38, blurRadius: 4),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              mapCredit(),
            ],
          ),
        ),
        PositionedDirectional(
          start: 10,
          top: 10,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MapButton(
                icon: Icons.add,
                label: s.t('crm.zoomIn'),
                onTap: () => _pin._zoomBy(1),
              ),
              const SizedBox(height: 6),
              MapButton(
                icon: Icons.remove,
                label: s.t('crm.zoomOut'),
                onTap: () => _pin._zoomBy(-1),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
