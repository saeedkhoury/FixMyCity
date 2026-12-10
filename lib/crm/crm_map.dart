/// The city map: a real street map (OpenStreetMap tiles, no key or billing)
/// fitted to the Operator's settlement border, with every report at its
/// position coloured by status and grouped when zoomed out. The camera cannot
/// leave the border, so neighbouring settlements are never shown.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../domain/models.dart';
import '../domain/service_area.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_data.dart';
import 'crm_widgets.dart';

/// Marker or group closer than this many screen pixels are grouped.
const double _groupPixels = 44;
const double _markerSize = 34;

/// Touch target of a marker or map button (48dp).
const double _hitSize = 48;

/// Public OpenStreetMap tiles. Fine for the demo and small pilots; a real
/// roll-out should point this at a paid or self-hosted tile server.
const String mapTileUrl = String.fromEnvironment(
  'MAP_TILES',
  defaultValue: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
);

class CityMap extends StatefulWidget {
  const CityMap({
    super.key,
    required this.reports,
    required this.onOpenReport,
    this.selectedId,
    this.height,
  });

  /// Reports to draw (already filtered by the caller).
  final List<Report> reports;
  final ValueChanged<String> onOpenReport;
  final String? selectedId;
  final double? height;

  @override
  State<CityMap> createState() => _CityMapState();
}

class _CityMapState extends State<CityMap> {
  final _controller = MapController();
  double? _zoom;

  /// The zoom at which the whole settlement fits: the map cannot zoom out
  /// further, so no neighbouring settlement comes into view.
  double? _fitZoom;

  /// The settlement of the signed-in Operator.
  ServiceArea get _area => areaOf(AppScope.of(context).user);

  LatLngBounds _bounds(ServiceArea a) =>
      LatLngBounds(LatLng(a.minLat, a.minLng), LatLng(a.maxLat, a.maxLng));

  /// Only reports with a real position inside the border are drawn.
  List<Report> get _placed =>
      widget.reports.where((r) => isOnMap(r, _area)).toList();

  LatLng _latLng(Report r) {
    final p = reportPoint(r)!;
    return LatLng(p.lat, p.lng);
  }

  /// Degrees covered by [_groupPixels] pixels at [zoom].
  double _groupDegrees(double zoom) =>
      360 / (256 * math.pow(2, zoom)) * _groupPixels;

  List<List<Report>> _groups(double zoom) {
    final reach = _groupDegrees(zoom);
    final groups = <List<Report>>[];
    final centres = <LatLng>[];
    for (final r in _placed) {
      final at = _latLng(r);
      var placed = false;
      for (var i = 0; i < groups.length; i++) {
        final c = centres[i];
        if (math.max(
              (c.latitude - at.latitude).abs(),
              (c.longitude - at.longitude).abs(),
            ) <
            reach) {
          groups[i].add(r);
          placed = true;
          break;
        }
      }
      if (!placed) {
        groups.add([r]);
        centres.add(at);
      }
    }
    return groups;
  }

  void _zoomBy(double delta) {
    final cam = _controller.camera;
    _controller.move(cam.center, cam.zoom + delta);
  }

  void _recentre() => _controller.fitCamera(
    CameraFit.bounds(bounds: _bounds(_area), padding: const EdgeInsets.all(8)),
  );

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final area = _area;
    final bounds = _bounds(area);
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _controller,
              options: MapOptions(
                initialCenter: bounds.center,
                initialZoom: 12,
                initialCameraFit: CameraFit.bounds(
                  bounds: bounds,
                  padding: const EdgeInsets.all(8),
                ),
                cameraConstraint: CameraConstraint.containCenter(
                  bounds: bounds,
                ),
                minZoom: _fitZoom ?? 10,
                onMapReady: () {
                  if (_fitZoom == null) {
                    setState(() => _fitZoom = _controller.camera.zoom);
                  }
                },
                maxZoom: 18,
                onPositionChanged: (camera, _) {
                  final changed =
                      _zoom == null || (camera.zoom - _zoom!).abs() > 0.05;
                  _zoom = camera.zoom;
                  if (changed && mounted) setState(() {});
                },
              ),
              children: [
                TileLayer(
                  urlTemplate: mapTileUrl,
                  userAgentPackageName: 'com.example.fixmycity',
                ),
                MarkerLayer(
                  markers: [for (final g in _groups(_zoom ?? 13)) _marker(g)],
                ),
                SimpleAttributionLayer.singleLink(text: '© OpenStreetMap'),
              ],
            ),
            PositionedDirectional(
              start: 10,
              top: 10,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _MapButton(
                    icon: Icons.add,
                    label: s.t('crm.zoomIn'),
                    onTap: () => _zoomBy(1),
                  ),
                  const SizedBox(height: 6),
                  _MapButton(
                    icon: Icons.remove,
                    label: s.t('crm.zoomOut'),
                    onTap: () => _zoomBy(-1),
                  ),
                  const SizedBox(height: 6),
                  _MapButton(
                    icon: Icons.my_location,
                    label: s.t('crm.recenter'),
                    onTap: _recentre,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _coincident(List<Report> group) {
    final first = reportPoint(group.first)!;
    return group.every((r) {
      final p = reportPoint(r)!;
      return p.lat == first.lat && p.lng == first.lng;
    });
  }

  void _tapGroup(List<Report> group) {
    if (!_coincident(group)) {
      final cam = _controller.camera;
      _controller.move(_latLng(group.first), cam.zoom + 2);
      return;
    }
    final s = AppScope.read(context).strings;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final r in group)
              ListTile(
                minVerticalPadding: 12,
                leading: Icon(Icons.location_on, color: statusColor(r.status)),
                title: Text(reportLabel(r.id)),
                subtitle: Text(
                  '${s.category(r.category)} · ${userText(r.streetOrArea)}',
                ),
                onTap: () {
                  Navigator.pop(sheet);
                  widget.onOpenReport(r.id);
                },
              ),
          ],
        ),
      ),
    );
  }

  Marker _marker(List<Report> group) {
    final first = group.first;
    final point = _latLng(first);
    if (group.length > 1) {
      final diameter = 38.0 + math.min(group.length, 14) * 2;
      final hit = math.max(diameter, _hitSize);
      return Marker(
        point: point,
        width: hit,
        height: hit,
        child: Semantics(
          label: '${group.length}',
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _tapGroup(group),
            child: Center(
              child: Container(
                width: diameter,
                height: diameter,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: Palette.primary,
                  border: Border.all(color: Colors.white70, width: 4),
                ),
                child: Text(
                  '${group.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }
    final selected = first.id == widget.selectedId;
    return Marker(
      point: point,
      width: _hitSize,
      height: _hitSize * 2,
      alignment: Alignment.topCenter,
      child: Semantics(
        button: true,
        label: reportLabel(first.id),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => widget.onOpenReport(first.id),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Icon(
              Icons.location_on,
              size: selected ? _markerSize + 10 : _markerSize,
              color: statusColor(first.status),
              shadows: const [Shadow(color: Colors.black26, blurRadius: 4)],
            ),
          ),
        ),
      ),
    );
  }
}

class _MapButton extends StatelessWidget {
  const _MapButton({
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
          width: _hitSize,
          height: _hitSize,
          child: Icon(icon, size: 20, color: Palette.text),
        ),
      ),
    ),
  );
}

/// The coloured status key shown on the map.
class MapLegend extends StatelessWidget {
  const MapLegend({super.key, required this.reports});
  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final unplaced = unplacedCount(reports, areaOf(AppScope.of(context).user));
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        if (unplaced > 0)
          Text(
            s.t('crm.unlocated', {'n': unplaced}),
            style: const TextStyle(fontSize: 12.5, fontStyle: FontStyle.italic),
          ),
        for (final st in const [
          ReportStatus.submitted,
          ReportStatus.inReview,
          ReportStatus.inProgress,
          ReportStatus.resolved,
          ReportStatus.rejected,
        ])
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, color: statusColor(st), size: 18),
              const SizedBox(width: 3),
              Text(
                '${s.status(st)} ${countStatus(reports, st)}',
                style: const TextStyle(fontSize: 12.5),
              ),
            ],
          ),
      ],
    );
  }
}
