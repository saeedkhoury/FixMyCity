/// How an Operator sees duplicates: a priority badge with the number of
/// reports on a problem, and a card listing the duplicate reports. The
/// problem with the most duplicates is handled first.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../state/app_state.dart';
import 'theme.dart';
import 'widgets.dart';

const Color _highFill = Color(0xFFFCE3E3);
const Color _highText = Color(0xFF8C1D18);
const Color _elevatedFill = Color(0xFFFFEFD2);
const Color _elevatedText = Color(0xFF7A4500);
const Color _normalFill = Color(0xFFE3EEFF);

/// "High priority · 4 reports". The label is text, never colour alone.
class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.group, this.compact = false});

  final IssueGroup group;

  /// For narrow table columns: only the count is written; the full label
  /// stays in the screen-reader text.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final level = group.priority;
    final (fill, text, icon) = switch (level) {
      PriorityLevel.high => (_highFill, _highText, Icons.priority_high),
      PriorityLevel.elevated => (
        _elevatedFill,
        _elevatedText,
        Icons.trending_up,
      ),
      PriorityLevel.normal => (
        _normalFill,
        Palette.textSecondary,
        Icons.people_outline,
      ),
    };
    final count = s.t('crm.reportsCount', {'n': group.reportCount});
    final label = level == PriorityLevel.normal
        ? count
        : '${s.t('crm.priority.${level.name}')} · $count';
    final shown = compact ? '${group.reportCount}' : label;
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: text),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  shown,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: text,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// On an original report: its duplicates. On a duplicate: a link to the
/// original. [onOpen] opens another report in the caller's own way.
class IssueSummaryCard extends StatelessWidget {
  const IssueSummaryCard({
    super.key,
    required this.report,
    required this.onOpen,
  });

  final Report report;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink();
    final original = report.duplicateOf;
    if (original != null) {
      return AppCard(
        color: Palette.tint,
        onTap: () => onOpen(original),
        child: Row(
          children: [
            const Icon(Icons.link, color: Palette.blue),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                s.t('crm.duplicateOfBadge', {'id': reportLabel(original)}),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const Icon(Icons.chevron_right, color: Palette.outline),
          ],
        ),
      );
    }
    final group = state.repository
        .issuesByPriority(user)
        .firstWhere((g) => g.original.id == report.id);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.t('crm.duplicatesTitle', {'n': group.duplicates.length}),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(child: PriorityBadge(group: group)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            group.duplicates.isEmpty
                ? s.t('crm.noDuplicates')
                : s.t('crm.duplicatesHint'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          for (final d in group.duplicates)
            InkWell(
              onTap: () => onOpen(d.id),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Text(
                      reportLabel(d.id),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${userText(d.ownerName)} · ${s.date(d.submittedAt)}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Palette.outline),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
