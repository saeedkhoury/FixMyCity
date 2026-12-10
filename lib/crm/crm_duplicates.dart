/// Duplicates: review reports that may repeat another, see every problem
/// reported more than once, and manage the links (link, unlink, correct).
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_actions.dart';
import 'crm_data.dart';
import 'crm_nav.dart';
import 'crm_widgets.dart';
import '../ui/glass_button.dart';

class CrmDuplicates extends StatelessWidget {
  const CrmDuplicates({super.key, required this.reports, required this.nav});
  final List<Report> reports;
  final CrmNav nav;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final open = reports.where((r) => !_isFinal(r)).toList();
    final reviews = [
      for (final r in open)
        if (potentialMatches(reports, r).isNotEmpty) r,
    ];
    final roots = reports.where((r) => r.duplicateCount > 0).toList()
      ..sort((a, b) => b.duplicateCount.compareTo(a.duplicateCount));
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        CrmPanel(
          title: s.t('crm.detectionReview'),
          icon: Icons.manage_search,
          child: reviews.isEmpty
              ? Text(s.t('crm.noReviews'))
              : Column(
                  children: [
                    for (final r in reviews.take(4))
                      _ReviewCard(report: r, all: reports, nav: nav),
                  ],
                ),
        ),
        CrmPanel(
          title: s.t('crm.duplicateGroups'),
          icon: Icons.layers_outlined,
          child: roots.isEmpty
              ? Text(s.t('crm.noDuplicates'))
              : Column(
                  children: [
                    for (final r in roots)
                      _GroupRow(root: r, all: reports, nav: nav),
                  ],
                ),
        ),
      ],
    );
  }
}

bool _isFinal(Report r) =>
    r.status == ReportStatus.resolved ||
    r.status == ReportStatus.rejected ||
    r.status == ReportStatus.withdrawn;

/// "Duplicate Detection Review": a report and the original it may repeat.
class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.report,
    required this.all,
    required this.nav,
  });
  final Report report;
  final List<Report> all;
  final CrmNav nav;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final best = potentialMatches(all, report).first;
    return AppCard(
      color: Palette.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PhotoTile(photo: report.photos.first, size: 72),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${s.t('crm.newReportLabel')} ${reportLabel(report.id)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${s.category(report.category)} · '
                      '${userText(report.streetOrArea)} · '
                      '${s.dateTime(report.submittedAt)}',
                    ),
                  ],
                ),
              ),
              StatusChip(report.status),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.info_outline, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${s.t('crm.potentialMatch')}: ${reportLabel(best.report.id)}'
                  ' · ${best.percent}% ${s.t('crm.similar')}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              OutlinedButton(
                onPressed: () => nav.openReport(report.id),
                child: Text(s.t('crm.notDuplicate')),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.link),
                label: Text(
                  s.t('crm.linkTo', {'id': reportLabel(best.report.id)}),
                ),
                onPressed: () => confirmLink(
                  context,
                  reports: [report],
                  original: best.report,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({required this.root, required this.all, required this.nav});
  final Report root;
  final List<Report> all;
  final CrmNav nav;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final dups = all.where((r) => r.duplicateOf == root.id).toList();
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => nav.openReport(root.id, tab: ReportTab.duplicates),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(vertical: 8),
        child: Row(
          children: [
            PhotoTile(photo: root.photos.first, size: 54),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${reportLabel(root.id)} · ${s.category(root.category)}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  Text(userText(root.streetOrArea)),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                dups.map((d) => reportLabel(d.id)).join(', '),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              s.t('crm.dupSummary', {'d': dups.length, 't': dups.length + 1}),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 12),
            StatusChip(root.status),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

enum _DupTab { related, similarity, history }

/// Duplicate Management for one original: related reports, similarity
/// analysis and the link history.
class DuplicateManagement extends StatefulWidget {
  const DuplicateManagement({
    super.key,
    required this.original,
    required this.all,
    required this.nav,
  });
  final Report original;
  final List<Report> all;
  final CrmNav nav;

  @override
  State<DuplicateManagement> createState() => _DuplicateManagementState();
}

class _DuplicateManagementState extends State<DuplicateManagement> {
  _DupTab _tab = _DupTab.related;
  final Set<String> _picked = {};

  List<Report> get _linked =>
      widget.all.where((r) => r.duplicateOf == widget.original.id).toList();

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final linked = _linked;
    final suggestions = suggestedDuplicates(widget.all, widget.original);
    final toLink = [
      for (final m in suggestions)
        if (_picked.contains(m.report.id)) m.report,
    ];
    final toUnlink = [
      for (final r in linked)
        if (_picked.contains(r.id)) r,
    ];
    return CrmPanel(
      title: s.t('crm.duplicateManagement'),
      icon: Icons.layers_outlined,
      trailing: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Palette.tint,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          s.t('crm.dupSummary', {'d': linked.length, 't': linked.length + 1}),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.t('crm.manageHint')),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final t in _DupTab.values)
                GlassPill(
                  label: t == _DupTab.related
                      ? s.t('crm.tab.related', {'n': linked.length})
                      : s.t('crm.tab.${t.name}'),
                  selected: _tab == t,
                  onSelected: () => setState(() => _tab = t),
                ),
            ],
          ),
          const SizedBox(height: 12),
          switch (_tab) {
            _DupTab.related => _related(s, linked, suggestions),
            _DupTab.similarity => _similarity(s, linked, suggestions),
            _DupTab.history => _history(s, linked),
          },
          if (_tab == _DupTab.related) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  icon: const Icon(Icons.link),
                  label: Text(s.t('crm.linkSelected', {'n': toLink.length})),
                  onPressed: toLink.isEmpty
                      ? null
                      : () async {
                          final ok = await confirmLink(
                            context,
                            reports: toLink,
                            original: widget.original,
                          );
                          if (ok) setState(_picked.clear);
                        },
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.link_off),
                  label: Text(s.t('crm.unlinkSelected')),
                  onPressed: toUnlink.isEmpty
                      ? null
                      : () async {
                          final ok = await confirmUnlink(
                            context,
                            reports: toUnlink,
                            original: widget.original,
                          );
                          if (ok) setState(_picked.clear);
                        },
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(s.t('crm.correction')),
                  onPressed: toUnlink.length != 1
                      ? null
                      : () async {
                          final target = await pickOriginal(
                            context,
                            report: toUnlink.single,
                            all: widget.all,
                          );
                          if (target == null || !context.mounted) return;
                          await confirmLink(
                            context,
                            reports: [toUnlink.single],
                            original: target,
                          );
                          setState(_picked.clear);
                        },
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(
    Strings s,
    Report r, {
    required int percent,
    required bool isLinked,
  }) {
    final checked = _picked.contains(r.id);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => widget.nav.openReport(r.id),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
        child: Row(
          children: [
            Checkbox(
              value: checked,
              onChanged: (v) => setState(
                () => v == true ? _picked.add(r.id) : _picked.remove(r.id),
              ),
            ),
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
                    '${s.category(r.category)} · '
                    '${userText(r.ownerName)}\n${s.dateTime(r.submittedAt)}',
                    style: const TextStyle(fontSize: 12.5),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Chip(
                  label: Text(
                    isLinked
                        ? s.t('detail.duplicateChip')
                        : s.t('crm.possibleDuplicate'),
                  ),
                  backgroundColor: isLinked
                      ? const Color(0xFFEAE6FF)
                      : const Color(0xFFDDF5E5),
                ),
              ),
            ),
            _Ring(percent: percent),
            const SizedBox(width: 12),
            SizedBox(
              width: 120,
              child: Text(
                s.t(percent >= 90 ? 'crm.simHigh' : 'crm.simMedium'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _related(Strings s, List<Report> linked, List<Match> suggestions) {
    if (linked.isEmpty && suggestions.isEmpty) {
      return Text(s.t('crm.noDuplicates'));
    }
    return Column(
      children: [
        for (final r in linked)
          _row(
            s,
            r,
            percent: similarityPercent(widget.original, r),
            isLinked: true,
          ),
        for (final m in suggestions)
          _row(s, m.report, percent: m.percent, isLinked: false),
      ],
    );
  }

  Widget _similarity(Strings s, List<Report> linked, List<Match> suggestions) {
    final rows = [
      for (final r in linked) (r, similarityPercent(widget.original, r)),
      for (final m in suggestions) (m.report, m.percent),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(s.t('crm.simExplain')),
        const SizedBox(height: 8),
        for (final (r, p) in rows)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Text(
                    reportLabel(r.id),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                Expanded(
                  child: LinearProgressIndicator(
                    value: p / 100,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Text('$p%'),
              ],
            ),
          ),
      ],
    );
  }

  Widget _history(Strings s, List<Report> linked) {
    final events = [
      for (final r in [widget.original, ...widget.all])
        for (final e in r.history)
          if ((e.kind == HistoryKind.linked ||
                  e.kind == HistoryKind.unlinked) &&
              (e.note == widget.original.id || r.id == widget.original.id))
            (r, e),
    ]..sort((a, b) => b.$2.at.compareTo(a.$2.at));
    final created = (widget.original, widget.original.history.first);
    return Column(
      children: [
        for (final (r, e) in [...events, created])
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
            child: Row(
              children: [
                Icon(
                  e.kind == HistoryKind.linked
                      ? Icons.link
                      : (e.kind == HistoryKind.unlinked
                            ? Icons.link_off
                            : Icons.description_outlined),
                  color: Palette.blue,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    e.kind == HistoryKind.linked
                        ? s.t('crm.hist.linked', {
                            'id': reportLabel(r.id),
                            'orig': reportLabel(widget.original.id),
                          })
                        : (e.kind == HistoryKind.unlinked
                              ? s.t('crm.hist.unlinked', {
                                  'id': reportLabel(r.id),
                                  'orig': reportLabel(widget.original.id),
                                })
                              : s.t('crm.hist.created', {
                                  'id': reportLabel(r.id),
                                  'name': userText(r.ownerName),
                                })),
                  ),
                ),
                Text(s.dateTime(e.at), style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
      ],
    );
  }
}

/// A ring showing a similarity percentage.
class _Ring extends StatelessWidget {
  const _Ring({required this.percent});
  final int percent;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 52,
    height: 52,
    child: Stack(
      alignment: Alignment.center,
      children: [
        CircularProgressIndicator(
          value: percent / 100,
          strokeWidth: 5,
          backgroundColor: const Color(0xFFE3EAF5),
          color: const Color(0xFF22B14C),
        ),
        Text(
          '$percent%',
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
        ),
      ],
    ),
  );
}
