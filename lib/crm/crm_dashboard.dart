/// The CRM Dashboard: counters, city map, categories, status split,
/// duplicate figures, the latest reports and recent activity. Every figure
/// is counted from the real reports.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_charts.dart';
import 'crm_data.dart';
import 'crm_map.dart';
import 'crm_nav.dart';
import 'crm_widgets.dart';
import '../ui/glass_button.dart';

enum MapFilter { all, open, inProgress, resolved }

bool mapFilterMatches(MapFilter f, Report r) => switch (f) {
  MapFilter.all => true,
  MapFilter.open =>
    r.status == ReportStatus.submitted || r.status == ReportStatus.inReview,
  MapFilter.inProgress => r.status == ReportStatus.inProgress,
  MapFilter.resolved => r.status == ReportStatus.resolved,
};

class CrmDashboard extends StatefulWidget {
  const CrmDashboard({super.key, required this.reports, required this.nav});
  final List<Report> reports;
  final CrmNav nav;

  @override
  State<CrmDashboard> createState() => _CrmDashboardState();
}

class _CrmDashboardState extends State<CrmDashboard> {
  MapFilter _filter = MapFilter.all;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final reports = widget.reports;
    final latest = [...reports]
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
    final shown = reports.where((r) => mapFilterMatches(_filter, r)).toList();
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 24, 24),
      children: [
        _kpis(s, reports),
        const SizedBox(height: 4),
        LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth > 1000;
            final map = CrmPanel(
              title: s.t('crm.cityMap'),
              icon: Icons.map_outlined,
              trailing: _filters(s),
              child: Column(
                children: [
                  CityMap(
                    reports: shown,
                    height: 330,
                    onOpenReport: widget.nav.openReport,
                  ),
                  const SizedBox(height: 10),
                  MapLegend(reports: reports),
                ],
              ),
            );
            final category = CrmPanel(
              title: s.t('crm.byCategory'),
              icon: Icons.assignment_outlined,
              child: CategoryBars(reports: reports),
            );
            final status = CrmPanel(
              title: s.t('crm.statusDistribution'),
              icon: Icons.stacked_bar_chart,
              child: StatusDonut(reports: reports),
            );
            final dup = _duplicates(s, reports);
            if (!wide) {
              return Column(children: [map, category, status, dup]);
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: map),
                const SizedBox(width: 14),
                Expanded(
                  flex: 7,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: category),
                          const SizedBox(width: 14),
                          Expanded(child: status),
                        ],
                      ),
                      dup,
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        LayoutBuilder(
          builder: (context, c) {
            final live = _live(s, latest.take(4).toList());
            final activity = _activity(s, reports);
            if (c.maxWidth <= 1000) return Column(children: [live, activity]);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: live),
                const SizedBox(width: 14),
                Expanded(flex: 5, child: activity),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _kpis(Strings s, List<Report> reports) {
    final tiles = [
      KpiTile(
        icon: Icons.assignment_outlined,
        color: Palette.blue,
        value: '${reports.length}',
        label: s.t('crm.totalReports'),
      ),
      KpiTile(
        icon: Icons.add,
        color: statusColor(ReportStatus.submitted),
        value: '${countStatus(reports, ReportStatus.submitted)}',
        label: s.t('crm.newReports'),
      ),
      KpiTile(
        icon: Icons.search,
        color: statusColor(ReportStatus.inReview),
        value: '${countStatus(reports, ReportStatus.inReview)}',
        label: s.status(ReportStatus.inReview),
      ),
      KpiTile(
        icon: Icons.build_outlined,
        color: statusColor(ReportStatus.inProgress),
        value: '${countStatus(reports, ReportStatus.inProgress)}',
        label: s.status(ReportStatus.inProgress),
      ),
      KpiTile(
        icon: Icons.check_circle_outline,
        color: statusColor(ReportStatus.resolved),
        value: '${countStatus(reports, ReportStatus.resolved)}',
        label: s.status(ReportStatus.resolved),
      ),
      KpiTile(
        icon: Icons.cancel_outlined,
        color: statusColor(ReportStatus.rejected),
        value: '${countStatus(reports, ReportStatus.rejected)}',
        label: s.status(ReportStatus.rejected),
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        final perRow = c.maxWidth > 1000 ? 6 : (c.maxWidth > 600 ? 3 : 2);
        final w = (c.maxWidth - (perRow - 1) * 12) / perRow;
        return Wrap(
          spacing: 12,
          children: [for (final t in tiles) SizedBox(width: w, child: t)],
        );
      },
    );
  }

  Widget _filters(Strings s) => Wrap(
    spacing: 6,
    children: [
      for (final f in MapFilter.values)
        GlassPill(
          label: s.t('crm.mapFilter.${f.name}'),
          selected: _filter == f,
          onSelected: () => setState(() => _filter = f),
        ),
    ],
  );

  Widget _duplicates(Strings s, List<Report> reports) {
    final dups = duplicateReportCount(reports);
    final issues = duplicateIssueCount(reports);
    final avg = issues == 0 ? 0.0 : dups / issues;
    Widget cell(String value, String label) => Expanded(
      child: Container(
        padding: const EdgeInsetsDirectional.all(12),
        decoration: BoxDecoration(
          color: Palette.tint,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 26,
                color: Palette.blue,
              ),
            ),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
    return CrmPanel(
      title: s.t('crm.duplicateReports'),
      icon: Icons.layers_outlined,
      trailing: TextButton(
        onPressed: () => widget.nav.goTo(CrmPage.duplicates),
        child: Text(s.t('crm.viewAll')),
      ),
      child: Row(
        children: [
          cell('$dups', s.t('crm.duplicateReports')),
          const SizedBox(width: 10),
          cell('$issues', s.t('crm.relatedIssues')),
          const SizedBox(width: 10),
          cell(avg.toStringAsFixed(1), s.t('crm.avgDuplicates')),
        ],
      ),
    );
  }

  Widget _live(Strings s, List<Report> latest) => CrmPanel(
    title: s.t('crm.liveReports'),
    icon: Icons.sensors,
    trailing: TextButton(
      onPressed: () => widget.nav.goTo(CrmPage.queue),
      child: Text(s.t('crm.viewAll')),
    ),
    child: Column(
      children: [
        for (final r in latest)
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => widget.nav.openReport(r.id),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
              child: Row(
                children: [
                  PhotoTile(photo: r.photos.first, size: 54),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reportLabel(r.id),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          s.category(r.category),
                          style: const TextStyle(
                            color: Palette.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        const Icon(Icons.place_outlined, size: 16),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            userText(r.streetOrArea),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      timeAgo(s, r.submittedAt),
                      style: const TextStyle(color: Palette.textSecondary),
                    ),
                  ),
                  StatusChip(r.status),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 92,
                    child: Text(
                      r.duplicateCount == 0
                          ? '–'
                          : (r.duplicateCount == 1
                                ? s.t('dup.one')
                                : s.t('dup.many', {'n': r.duplicateCount})),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
      ],
    ),
  );

  Widget _activity(Strings s, List<Report> reports) => CrmPanel(
    title: s.t('crm.recentActivity'),
    icon: Icons.monitor_heart_outlined,
    child: Column(
      children: [
        for (final e in recentActivity(reports))
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Palette.tint,
                  child: Icon(_activityIcon(e.entry), color: Palette.blue),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(describeActivity(s, e))),
                const SizedBox(width: 8),
                Text(
                  s.dateTime(e.entry.at),
                  style: const TextStyle(
                    color: Palette.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

IconData _activityIcon(HistoryEntry e) => switch (e.kind) {
  HistoryKind.created => Icons.add_circle_outline,
  HistoryKind.statusChange => Icons.sync_alt,
  HistoryKind.hidden => Icons.visibility_off_outlined,
  HistoryKind.shown => Icons.visibility_outlined,
  HistoryKind.linked => Icons.link,
  HistoryKind.unlinked => Icons.link_off,
  HistoryKind.edited => Icons.edit_outlined,
};

/// "Report #FM-2 moved to In Progress, by Operator".
String describeActivity(Strings s, ActivityEvent e) {
  final id = reportLabel(e.report.id);
  final who = switch (e.entry.actor) {
    HistoryActor.operator => s.t('detail.byOperator'),
    HistoryActor.resident => userText(e.report.ownerName),
    HistoryActor.service => s.t('detail.byService'),
  };
  final what = switch (e.entry.kind) {
    HistoryKind.created => s.t('crm.act.created', {'id': id}),
    HistoryKind.statusChange => s.t('crm.act.status', {
      'id': id,
      'status': e.entry.to == null ? '' : s.status(e.entry.to!),
    }),
    HistoryKind.hidden => s.t('crm.act.hidden', {'id': id}),
    HistoryKind.shown => s.t('crm.act.shown', {'id': id}),
    HistoryKind.linked => s.t('crm.act.linked', {
      'id': id,
      'to': reportLabel(e.entry.note ?? ''),
    }),
    HistoryKind.unlinked => s.t('crm.act.unlinked', {'id': id}),
    HistoryKind.edited => s.t('crm.act.edited', {'id': id}),
  };
  return '$what · $who';
}

/// "5 min ago", "3 h ago", "2 d ago".
String timeAgo(Strings s, DateTime at) {
  final d = DateTime.now().difference(at);
  if (d.inMinutes < 1) return s.t('crm.justNow');
  if (d.inMinutes < 60) return s.t('crm.ago.min', {'n': d.inMinutes});
  if (d.inHours < 24) return s.t('crm.ago.hour', {'n': d.inHours});
  return s.t('crm.ago.day', {'n': d.inDays});
}
