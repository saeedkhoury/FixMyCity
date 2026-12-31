/// SCR-11 Report Detail (MK-05): photos, details, current status and the
/// complete history with notes and reasons (FR-35, FR-36). The history and
/// detail pieces are shared with the Operator's screen.
library;

import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/report_gateway.dart';
import '../../data/report_repository.dart';
import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../l10n/strings.dart';
import '../../state/app_state.dart';
import '../edit_history.dart';
import '../theme.dart';
import '../widgets.dart';
import '../glass_button.dart';
import 'new_report_screen.dart';

class ReportDetailScreen extends StatefulWidget {
  const ReportDetailScreen({super.key, required this.reportId});
  final String reportId;

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

enum _Tab { details, history, duplicates }

class _ReportDetailScreenState extends State<ReportDetailScreen> {
  _Tab _tab = _Tab.details;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // FR-36: opening a report removes its "Updated" marker.
    final state = AppScope.read(context);
    final user = state.user;
    if (user == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        state.markSeen(state.repository.reportFor(user, widget.reportId));
      } on RepoException {
        // Not this user's report; the build shows nothing private.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) {
      return PageShell(
        title: s.t('detail.title'),
        children: [EmptyState(text: s.t('mine.guest'))],
      );
    }
    final Report report;
    try {
      report = state.repository.reportFor(user, widget.reportId);
    } on RepoException {
      return PageShell(
        title: s.t('detail.title'),
        children: [EmptyState(text: s.t('common.notAllowed'))],
      );
    }
    return PageShell(
      title: s.t('detail.title'),
      actions: [
        IconButton(
          tooltip: s.t('common.refresh'),
          onPressed: state.reportsChanged,
          icon: const Icon(Icons.refresh),
        ),
      ],
      children: [
        Text(
          reportLabel(report.id),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        _TabBar(
          tab: _tab,
          duplicates: report.linked.length,
          onSelect: (t) => setState(() => _tab = t),
        ),
        const SizedBox(height: 12),
        switch (_tab) {
          _Tab.details => _DetailsTab(report: report),
          _Tab.history => HistoryList(report: report),
          _Tab.duplicates => _DuplicatesTab(report: report),
        },
      ],
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.tab,
    required this.duplicates,
    required this.onSelect,
  });

  final _Tab tab;
  final int duplicates;
  final ValueChanged<_Tab> onSelect;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final labels = {
      _Tab.details: s.t('detail.tabDetails'),
      _Tab.history: s.t('detail.tabHistory'),
      _Tab.duplicates: s.t('detail.tabDuplicates', {'n': duplicates}),
    };
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final t in _Tab.values)
          GlassPill(
            label: labels[t]!,
            selected: tab == t,
            onSelected: () => onSelect(t),
          ),
      ],
    );
  }
}

class _DetailsTab extends StatelessWidget {
  const _DetailsTab({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportPhotos(report: report),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailRow(
                icon: Icons.category_outlined,
                label: s.t('detail.category'),
                value: s.category(report.category),
              ),
              LocationRows(report: report),
              DetailRow(
                icon: Icons.notes,
                label: s.t('detail.description'),
                value: report.description.isEmpty
                    ? s.t('detail.noDescription')
                    : userText(report.description),
              ),
              DetailRow(
                icon: Icons.flag_outlined,
                label: s.t('detail.status'),
                child: StatusChip(report.status),
              ),
              if (followedStatus(report) case final status?)
                DetailRow(
                  icon: Icons.link,
                  label: s.t('detail.originalReport'),
                  child: StatusChip(status),
                ),
            ],
          ),
        ),
        if (report.status == ReportStatus.submitted) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              SecondaryButton(
                label: s.t('edit.button'),
                icon: Icons.edit_outlined,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => NewReportScreen(editing: report),
                  ),
                ),
              ),
              SecondaryButton(
                label: s.t('detail.withdraw'),
                icon: Icons.undo,
                onPressed: () => _withdraw(context, report),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// FR-40: ask first, then withdraw the report while it is still Submitted.
Future<void> _withdraw(BuildContext context, Report report) async {
  final state = AppScope.of(context);
  final s = state.strings;
  final user = state.user;
  if (user == null) return;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(s.t('detail.withdrawTitle')),
      content: Text(s.t('detail.withdrawBody')),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog, false),
          child: Text(s.t('common.cancel')),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialog, true),
          child: Text(s.t('detail.withdraw')),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  try {
    await state.gateway.withdraw(user, report.id);
    if (context.mounted) showMessage(context, s.t('detail.withdrawn'));
  } on RepoException catch (e) {
    unawaited(state.gateway.refresh());
    if (!context.mounted) return;
    final started = e.error == RepoError.invalidTransition;
    showMessage(
      context,
      s.t(started ? 'detail.withdrawTooLate' : 'common.notAllowed'),
    );
  } on GatewayOfflineException {
    // The server may have received it: show what it really holds.
    unawaited(state.gateway.refresh());
    if (context.mounted) showMessage(context, s.t('common.offline'));
  }
}

/// The original and its linked duplicates, as far as a Resident may see
/// them: id, date and street only.
class _DuplicatesTab extends StatelessWidget {
  const _DuplicatesTab({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    if (report.linked.isEmpty) {
      return EmptyState(text: s.t('detail.noDuplicates'));
    }
    final original = report.linked.where((l) => l.isOriginal);
    final others = report.linked.where((l) => !l.isOriginal);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!report.isDuplicate)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 8),
            child: Text(
              s.t('detail.issueTotal', {
                'd': report.duplicateCount,
                't': report.duplicateCount + 1,
              }),
            ),
          ),
        SectionLabel(s.t('detail.originalReport')),
        if (report.isDuplicate)
          for (final l in original) _LinkedTile(link: l)
        else
          _LinkedTile(
            link: LinkedReport(
              id: report.id,
              submittedAt: report.submittedAt,
              streetOrArea: report.streetOrArea,
              isOriginal: true,
            ),
            isThis: true,
          ),
        SectionLabel(s.t('detail.linkedDuplicates', {'n': others.length})),
        for (final l in others) _LinkedTile(link: l),
        if (report.isDuplicate)
          _LinkedTile(
            link: LinkedReport(
              id: report.id,
              submittedAt: report.submittedAt,
              streetOrArea: report.streetOrArea,
              isOriginal: false,
            ),
            isThis: true,
          ),
      ],
    );
  }
}

class _LinkedTile extends StatelessWidget {
  const _LinkedTile({required this.link, this.isThis = false});
  final LinkedReport link;
  final bool isThis;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return AppCard(
      color: isThis ? Palette.tint : Colors.white,
      padding: const EdgeInsetsDirectional.all(12),
      child: Row(
        children: [
          const Icon(Icons.link, color: Palette.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reportLabel(link.id),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  [
                    if (link.category != null) s.category(link.category!),
                    userText(link.streetOrArea),
                    s.date(link.submittedAt),
                  ].join(' · '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (link.status != null) ...[
                  const SizedBox(height: 4),
                  StatusChip(link.status!),
                ],
              ],
            ),
          ),
          if (isThis)
            Text(
              s.t('detail.thisReport'),
              style: const TextStyle(
                color: Palette.blue,
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }
}

class ReportPhotos extends StatelessWidget {
  const ReportPhotos({super.key, required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Row(
        children: [
          for (final photo in report.photos)
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: LayoutBuilder(
                    builder: (context, c) =>
                        PhotoTile(photo: photo, size: c.maxWidth),
                  ),
                ),
              ),
            ),
          for (var i = report.photos.length; i < 3; i++)
            const Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.child,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Palette.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 2),
                if (value != null) Text(value!),
                ?child,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Typed text is shown as text, never as coordinates or a verified address
/// (FR-15). Coordinates appear only for Operators (FR-44).
class LocationRows extends StatelessWidget {
  const LocationRows({super.key, required this.report, this.operator = false});
  final Report report;
  final bool operator;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final lines = <String>[
      if (report.locationText != null) userText(report.locationText!),
      if (report.locationText == null)
        s.t(report.positionFromMap ? 'new.pinned' : 'detail.detected'),
      if (operator && report.coordinates != null)
        s.t('detail.coordinates', {'c': report.coordinates!}),
    ];
    return Column(
      children: [
        DetailRow(
          icon: Icons.place_outlined,
          label: s.t('detail.location'),
          value: lines.join('\n'),
        ),
        DetailRow(
          icon: Icons.signpost_outlined,
          label: s.t('detail.street'),
          value: userText(report.streetOrArea),
        ),
      ],
    );
  }
}

/// The history, newest first, with date and time of every entry (FR-35).
class HistoryList extends StatelessWidget {
  const HistoryList({super.key, required this.report, this.bare = false});
  final Report report;

  /// Without its own card, for use inside another panel.
  final bool bare;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final entries = report.history.reversed.toList();
    final tiles = Column(
      children: [
        for (final (i, entry) in entries.indexed)
          _HistoryEntryTile(
            entry: entry,
            strings: s,
            isLatest: i == 0,
            isLast: i == entries.length - 1,
          ),
      ],
    );
    return bare ? tiles : AppCard(child: tiles);
  }
}

class _HistoryEntryTile extends StatelessWidget {
  const _HistoryEntryTile({
    required this.entry,
    required this.strings,
    required this.isLatest,
    required this.isLast,
  });

  final HistoryEntry entry;
  final Strings strings;
  final bool isLatest;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    final title = switch (entry.kind) {
      HistoryKind.created || HistoryKind.statusChange => null,
      HistoryKind.hidden => s.t('detail.hidden'),
      HistoryKind.shown => s.t('detail.shown'),
      HistoryKind.linked => s.t('detail.linkedEntry', {
        'id': reportLabel(entry.note ?? ''),
      }),
      HistoryKind.unlinked => s.t('detail.unlinkedEntry', {
        'id': reportLabel(entry.note ?? ''),
      }),
      HistoryKind.edited => s.t('edit.entry'),
    };
    final operator = AppScope.of(context).user?.role == UserRole.operator;
    final actor = switch (entry.actor) {
      HistoryActor.operator => s.t('detail.byOperator'),
      HistoryActor.resident => s.t('detail.byResident'),
      HistoryActor.service => s.t('detail.byService'),
    };
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                margin: const EdgeInsetsDirectional.only(top: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isLatest ? Palette.blue : Colors.white,
                  border: Border.all(color: Palette.blue, width: 2),
                ),
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, color: Palette.tint)),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null)
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    )
                  else if (entry.to != null)
                    StatusChip(entry.to!),
                  const SizedBox(height: 4),
                  Text(
                    '${s.dateTime(entry.at)} · $actor',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  for (final change in entry.changes)
                    Text(describeFieldChange(s, change, operator: operator)),
                  if (entry.note != null &&
                      entry.kind != HistoryKind.linked &&
                      entry.kind != HistoryKind.unlinked)
                    Text(s.t('detail.note', {'text': userText(entry.note!)})),
                  if (entry.reason != null)
                    Text(
                      s.t('detail.reason', {'text': userText(entry.reason!)}),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
