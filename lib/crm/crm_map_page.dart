/// City Map: all reports on the map with status filters, and a card for the
/// selected report.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../domain/service_area.dart';
import '../state/app_state.dart';
import '../ui/widgets.dart';
import 'crm_dashboard.dart' show MapFilter, mapFilterMatches;
import 'crm_map.dart';
import 'crm_nav.dart';
import '../ui/glass_button.dart';

class CrmMapPage extends StatefulWidget {
  const CrmMapPage({super.key, required this.reports, required this.nav});
  final List<Report> reports;
  final CrmNav nav;

  @override
  State<CrmMapPage> createState() => _CrmMapPageState();
}

class _CrmMapPageState extends State<CrmMapPage> {
  MapFilter _filter = MapFilter.all;
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final shown = widget.reports
        .where((r) => mapFilterMatches(_filter, r))
        .toList();
    final sel = shown.where((r) => r.id == _selected).firstOrNull;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.location_city, size: 18),
                label: Text(areaOf(AppScope.of(context).user).name),
              ),
              for (final f in MapFilter.values)
                GlassPill(
                  label: s.t('crm.mapFilter.${f.name}'),
                  selected: _filter == f,
                  onSelected: () => setState(() => _filter = f),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: CityMap(
                    reports: shown,
                    selectedId: _selected,
                    onOpenReport: (id) => setState(() => _selected = id),
                  ),
                ),
                if (sel != null)
                  PositionedDirectional(
                    top: 12,
                    end: 12,
                    width: 280,
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  reportLabel(sel.id),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: s.t('common.cancel'),
                                onPressed: () =>
                                    setState(() => _selected = null),
                                icon: const Icon(Icons.close),
                              ),
                            ],
                          ),
                          Text(s.category(sel.category)),
                          const SizedBox(height: 8),
                          PhotoTile(photo: sel.photos.first, size: 120),
                          const SizedBox(height: 8),
                          StatusChip(sel.status),
                          if (sel.duplicateCount > 0)
                            Text(
                              s.t('crm.dupSummary', {
                                'd': sel.duplicateCount,
                                't': sel.duplicateCount + 1,
                              }),
                            ),
                          Text(userText(sel.streetOrArea)),
                          const SizedBox(height: 8),
                          PrimaryButton(
                            label: s.t('crm.viewReport'),
                            onPressed: () => widget.nav.openReport(sel.id),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          MapLegend(reports: widget.reports),
        ],
      ),
    );
  }
}
