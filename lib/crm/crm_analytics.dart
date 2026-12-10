/// Analytics: report volume per day, status and category split, and the
/// duplicate figures, counted from the real reports.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import 'crm_charts.dart';
import 'crm_data.dart';
import 'crm_widgets.dart';

class CrmAnalytics extends StatelessWidget {
  const CrmAnalytics({super.key, required this.reports});
  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final resolved = countStatus(reports, ReportStatus.resolved);
    final rate = reports.isEmpty
        ? 0
        : (resolved * 100 / reports.length).round();
    final dups = duplicateReportCount(reports);
    final issues = duplicateIssueCount(reports);
    final perDay = <DateTime, int>{};
    for (final r in reports) {
      final d = DateTime(
        r.submittedAt.year,
        r.submittedAt.month,
        r.submittedAt.day,
      );
      perDay[d] = (perDay[d] ?? 0) + 1;
    }
    final days = perDay.keys.toList()..sort();
    final shown = days.length > 10 ? days.sublist(days.length - 10) : days;
    final most = perDay.values.fold<int>(1, (a, b) => a > b ? a : b);
    Widget tile(Widget t) => SizedBox(width: 260, child: t);
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            tile(
              KpiTile(
                icon: Icons.assignment_outlined,
                color: Palette.blue,
                value: '${reports.length}',
                label: s.t('crm.totalReports'),
              ),
            ),
            tile(
              KpiTile(
                icon: Icons.check_circle_outline,
                color: statusColor(ReportStatus.resolved),
                value: '$rate%',
                label: s.t('crm.resolutionRate'),
              ),
            ),
            tile(
              KpiTile(
                icon: Icons.layers_outlined,
                color: statusColor(ReportStatus.duplicate),
                value: '$dups',
                label: s.t('crm.duplicateReports'),
              ),
            ),
            tile(
              KpiTile(
                icon: Icons.link,
                color: Palette.blue,
                value: issues == 0 ? '0.0' : (dups / issues).toStringAsFixed(1),
                label: s.t('crm.avgDuplicates'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        CrmPanel(
          title: s.t('crm.reportsPerDay'),
          icon: Icons.bar_chart,
          child: SizedBox(
            height: 190,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final d in shown)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('${perDay[d]}'),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          height: 120 * perDay[d]! / most,
                          decoration: BoxDecoration(
                            gradient: Palette.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        Text(s.date(d), style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, c) {
            final cat = CrmPanel(
              title: s.t('crm.byCategory'),
              icon: Icons.assignment_outlined,
              child: CategoryBars(reports: reports),
            );
            final st = CrmPanel(
              title: s.t('crm.statusDistribution'),
              icon: Icons.stacked_bar_chart,
              child: StatusDonut(reports: reports),
            );
            if (c.maxWidth < 900) return Column(children: [cat, st]);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: cat),
                const SizedBox(width: 14),
                Expanded(child: st),
              ],
            );
          },
        ),
      ],
    );
  }
}
