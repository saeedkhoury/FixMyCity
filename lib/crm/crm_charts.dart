/// Charts for the CRM: status donut and category bars, from real counts.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_data.dart';
import 'crm_widgets.dart';

const List<ReportStatus> chartStatuses = [
  ReportStatus.resolved,
  ReportStatus.inProgress,
  ReportStatus.inReview,
  ReportStatus.submitted,
  ReportStatus.rejected,
  ReportStatus.withdrawn,
];

/// Donut of reports by status with the total in the middle, and the
/// percentage of each status beside it.
class StatusDonut extends StatelessWidget {
  const StatusDonut({super.key, required this.reports, this.size = 150});
  final List<Report> reports;
  final double size;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final total = reports.length;
    final counts = [for (final st in chartStatuses) countStatus(reports, st)];
    return Row(
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(size),
                painter: _DonutPainter(
                  values: counts,
                  colors: [for (final st in chartStatuses) statusColor(st)],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$total',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 26,
                    ),
                  ),
                  Text(
                    s.t('crm.totalReports'),
                    style: const TextStyle(
                      fontSize: 11,
                      color: Palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            children: [
              for (final (i, st) in chartStatuses.indexed)
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.circle, size: 12, color: statusColor(st)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(s.status(st))),
                      Text(
                        total == 0
                            ? '0%'
                            : '${(counts[i] * 100 / total).round()}%',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({required this.values, required this.colors});
  final List<int> values;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<int>(0, (a, b) => a + b);
    final rect = Offset.zero & size;
    final stroke = size.width * 0.17;
    final arc = rect.deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = const Color(0xFFE3EAF5);
    canvas.drawArc(arc, 0, math.pi * 2, false, base);
    if (total == 0) return;
    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      if (values[i] == 0) continue;
      final sweep = math.pi * 2 * values[i] / total;
      canvas.drawArc(
        arc,
        start,
        math.max(sweep - 0.03, 0.01),
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = colors[i],
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.values.toString() != values.toString();
}

/// One bar per category: icon, name, count, share and a bar.
class CategoryBars extends StatelessWidget {
  const CategoryBars({super.key, required this.reports});
  final List<Report> reports;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final total = reports.length;
    final most = ReportCategory.values
        .map((c) => reports.where((r) => r.category == c).length)
        .fold<int>(1, math.max);
    return Column(
      children: [
        for (final c in ReportCategory.values)
          Builder(
            builder: (_) {
              final n = reports.where((r) => r.category == c).length;
              return Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(categoryIcon(c), size: 20, color: Palette.text),
                        const SizedBox(width: 8),
                        Expanded(child: Text(s.category(c))),
                        Text(
                          '$n',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 40,
                          child: Text(
                            total == 0 ? '0%' : '${(n * 100 / total).round()}%',
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                              color: Palette.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: n / most,
                        minHeight: 5,
                        backgroundColor: Palette.tint,
                        color: Palette.blue,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}
