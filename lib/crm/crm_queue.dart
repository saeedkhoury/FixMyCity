/// Reports Queue: every report with filters, sorting, selection, paging and
/// the duplicate count of each, as in the municipal reference screen.
library;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_data.dart';
import 'crm_nav.dart';
import 'crm_widgets.dart';

enum QueueSort { newest, oldest, mostDuplicates }

const List<int> pageSizes = [8, 16, 32];

class CrmQueue extends StatefulWidget {
  const CrmQueue({
    super.key,
    required this.reports,
    required this.newIds,
    required this.nav,
    this.initialSearch = '',
  });

  final List<Report> reports;
  final Set<String> newIds;
  final CrmNav nav;
  final String initialSearch;

  @override
  State<CrmQueue> createState() => _CrmQueueState();
}

class _CrmQueueState extends State<CrmQueue> {
  late final TextEditingController _search;
  ReportStatus? _status;
  ReportCategory? _category;
  DateTimeRange? _range;
  // The problem with the most duplicates is treated first.
  QueueSort _sort = QueueSort.mostDuplicates;
  bool _grid = false;
  int _page = 0;
  int _pageSize = pageSizes.first;
  final Set<String> _selected = {};
  bool _onlyGroups = false;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: widget.initialSearch);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Report> _filtered(Strings s) {
    final q = _search.text.trim().toLowerCase();
    bool matches(Report r) => [
      r.id,
      reportLabel(r.id),
      r.streetOrArea,
      r.ownerName,
      r.description,
      r.locationText ?? '',
      s.category(r.category),
    ].join(' ').toLowerCase().contains(q);
    final list = widget.reports.where((r) {
      if (_status != null && r.status != _status) return false;
      if (_category != null && r.category != _category) return false;
      if (_onlyGroups && r.duplicateCount == 0) return false;
      final range = _range;
      if (range != null &&
          (r.submittedAt.isBefore(range.start) ||
              r.submittedAt.isAfter(range.end.add(const Duration(days: 1))))) {
        return false;
      }
      return q.isEmpty || matches(r);
    }).toList();
    switch (_sort) {
      case QueueSort.newest:
        list.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
      case QueueSort.oldest:
        list.sort((a, b) => a.submittedAt.compareTo(b.submittedAt));
      case QueueSort.mostDuplicates:
        list.sort((a, b) {
          final byCount = b.duplicateCount.compareTo(a.duplicateCount);
          return byCount != 0
              ? byCount
              : b.submittedAt.compareTo(a.submittedAt);
        });
    }
    // A report that just arrived is shown first, so it is never lost on
    // another page behind older, more-duplicated problems.
    final fresh = list.where((r) => widget.newIds.contains(r.id)).toList();
    if (fresh.isEmpty) return list;
    return [...fresh, ...list.where((r) => !widget.newIds.contains(r.id))];
  }

  void _reset(VoidCallback change) => setState(() {
    change();
    _page = 0;
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final all = widget.reports;
    final rows = _filtered(s);
    final pages = (rows.length / _pageSize).ceil().clamp(1, 9999);
    final page = _page.clamp(0, pages - 1);
    final from = page * _pageSize;
    final visible = rows.skip(from).take(_pageSize).toList();
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        _kpis(s, all),
        const SizedBox(height: 4),
        _filterBar(s),
        AppCard(
          padding: const EdgeInsetsDirectional.all(8),
          child: Column(
            children: [
              if (_grid) _gridView(s, visible) else _table(s, visible),
              if (rows.isEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.all(32),
                  child: Text(s.t('crm.noMatch')),
                ),
              _pager(s, rows.length, from, visible.length, page, pages),
            ],
          ),
        ),
      ],
    );
  }

  Widget _kpis(Strings s, List<Report> all) {
    KpiTile tile(
      IconData icon,
      Color color,
      int n,
      String label,
      ReportStatus? st,
    ) => KpiTile(
      icon: icon,
      color: color,
      value: '$n',
      label: label,
      selected: st != null && _status == st && !_onlyGroups,
      onTap: () => _reset(() {
        _onlyGroups = false;
        _status = _status == st ? null : st;
      }),
    );
    final tiles = [
      tile(
        Icons.description_outlined,
        Palette.blue,
        all.length,
        s.t('crm.totalReports'),
        null,
      ),
      tile(
        Icons.fiber_manual_record,
        statusColor(ReportStatus.submitted),
        countStatus(all, ReportStatus.submitted),
        s.t('crm.newReports'),
        ReportStatus.submitted,
      ),
      tile(
        Icons.schedule,
        statusColor(ReportStatus.inReview),
        countStatus(all, ReportStatus.inReview),
        s.status(ReportStatus.inReview),
        ReportStatus.inReview,
      ),
      tile(
        Icons.build_outlined,
        statusColor(ReportStatus.inProgress),
        countStatus(all, ReportStatus.inProgress),
        s.status(ReportStatus.inProgress),
        ReportStatus.inProgress,
      ),
      tile(
        Icons.check_circle_outline,
        statusColor(ReportStatus.resolved),
        countStatus(all, ReportStatus.resolved),
        s.status(ReportStatus.resolved),
        ReportStatus.resolved,
      ),
      tile(
        Icons.cancel_outlined,
        statusColor(ReportStatus.rejected),
        countStatus(all, ReportStatus.rejected),
        s.status(ReportStatus.rejected),
        ReportStatus.rejected,
      ),
      KpiTile(
        icon: Icons.link,
        color: statusColor(ReportStatus.duplicate),
        value: '${duplicateIssueCount(all)}',
        label: s.t('crm.kpiGroups'),
        selected: _onlyGroups,
        onTap: () => _reset(() {
          _status = null;
          _onlyGroups = !_onlyGroups;
        }),
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        final per = c.maxWidth > 1100 ? 7 : (c.maxWidth > 700 ? 4 : 2);
        final w = (c.maxWidth - (per - 1) * 12) / per;
        return Wrap(
          spacing: 12,
          children: [for (final t in tiles) SizedBox(width: w, child: t)],
        );
      },
    );
  }

  Widget _filterBar(Strings s) {
    Widget labelled(String label, Widget child) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Palette.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        child,
      ],
    );
    final range = _range;
    return AppCard(
      padding: const EdgeInsetsDirectional.all(12),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.end,
        children: [
          SizedBox(
            width: 280,
            child: TextField(
              controller: _search,
              onChanged: (_) => _reset(() {}),
              decoration: InputDecoration(
                hintText: s.t('crm.searchHint'),
                prefixIcon: const Icon(Icons.search),
                suffixText: '⌘K',
              ),
            ),
          ),
          labelled(
            s.t('crm.filterStatus'),
            SizedBox(
              width: 170,
              child: DropdownButton<ReportStatus?>(
                isExpanded: true,
                value: _status,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(
                    value: null,
                    child: Text(s.t('crm.allStatuses')),
                  ),
                  for (final st in const [
                    ReportStatus.submitted,
                    ReportStatus.inReview,
                    ReportStatus.inProgress,
                    ReportStatus.resolved,
                    ReportStatus.rejected,
                  ])
                    DropdownMenuItem(value: st, child: Text(s.status(st))),
                ],
                onChanged: (v) => _reset(() => _status = v),
              ),
            ),
          ),
          labelled(
            s.t('crm.filterCategory'),
            SizedBox(
              width: 190,
              child: DropdownButton<ReportCategory?>(
                isExpanded: true,
                value: _category,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(
                    value: null,
                    child: Text(s.t('crm.allCategories')),
                  ),
                  for (final c in ReportCategory.values)
                    DropdownMenuItem(value: c, child: Text(s.category(c))),
                ],
                onChanged: (v) => _reset(() => _category = v),
              ),
            ),
          ),
          labelled(
            s.t('crm.dateRange'),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: Text(
                range == null
                    ? s.t('crm.anyDate')
                    : '${s.date(range.start)} – ${s.date(range.end)}',
              ),
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                  initialDateRange: range,
                );
                if (picked != null) _reset(() => _range = picked);
              },
            ),
          ),
          labelled(
            s.t('crm.sortBy'),
            SizedBox(
              width: 190,
              child: DropdownButton<QueueSort>(
                isExpanded: true,
                value: _sort,
                underline: const SizedBox.shrink(),
                items: [
                  for (final o in QueueSort.values)
                    DropdownMenuItem(
                      value: o,
                      child: Text(s.t('crm.sort.${o.name}')),
                    ),
                ],
                onChanged: (v) => _reset(() => _sort = v ?? _sort),
              ),
            ),
          ),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: false,
                icon: const Icon(Icons.view_list),
                tooltip: s.t('crm.listView'),
              ),
              ButtonSegment(
                value: true,
                icon: const Icon(Icons.grid_view),
                tooltip: s.t('crm.gridView'),
              ),
            ],
            selected: {_grid},
            onSelectionChanged: (v) => setState(() => _grid = v.first),
          ),
          IconButton.filledTonal(
            tooltip: s.t('common.refresh'),
            onPressed: () => AppScope.read(context).reportsChanged(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  Widget _table(Strings s, List<Report> rows) {
    final allOnPage =
        rows.isNotEmpty && rows.every((r) => _selected.contains(r.id));
    TextStyle head() => const TextStyle(
      fontWeight: FontWeight.w800,
      color: Palette.text,
      fontSize: 13.5,
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 1020),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 8,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: allOnPage,
                    onChanged: (v) => setState(() {
                      for (final r in rows) {
                        v == true
                            ? _selected.add(r.id)
                            : _selected.remove(r.id);
                      }
                    }),
                  ),
                  _cell(130, Text(s.t('crm.colId'), style: head())),
                  _cell(80, Text(s.t('crm.colPhoto'), style: head())),
                  _cell(170, Text(s.t('crm.colCategory'), style: head())),
                  _cell(140, Text(s.t('crm.colLocation'), style: head())),
                  _cell(140, Text(s.t('crm.colReporter'), style: head())),
                  _cell(150, Text(s.t('crm.colSubmitted'), style: head())),
                  _cell(120, Text(s.t('crm.colStatus'), style: head())),
                  _cell(120, Text(s.t('crm.colDuplicates'), style: head())),
                  _cell(150, Text(s.t('crm.colActions'), style: head())),
                ],
              ),
            ),
            const Divider(height: 1),
            for (final r in rows) _row(s, r),
          ],
        ),
      ),
    );
  }

  Widget _cell(double width, Widget child) =>
      SizedBox(width: width, child: child);

  Widget _row(Strings s, Report r) {
    final isNew = widget.newIds.contains(r.id);
    return InkWell(
      onTap: () => widget.nav.openReport(r.id),
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 8,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isNew ? Palette.tint : null,
          border: const Border(bottom: BorderSide(color: Color(0x14000000))),
        ),
        child: Row(
          children: [
            Checkbox(
              value: _selected.contains(r.id),
              onChanged: (v) => setState(
                () => v == true ? _selected.add(r.id) : _selected.remove(r.id),
              ),
            ),
            _cell(
              130,
              Row(
                children: [
                  Flexible(
                    child: Text(
                      reportLabel(r.id),
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  if (isNew)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 4),
                      child: Text(
                        s.t('crm.new'),
                        style: const TextStyle(
                          color: Palette.blue,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            _cell(80, PhotoTile(photo: r.photos.first, size: 52)),
            _cell(
              170,
              Row(
                children: [
                  Icon(categoryIcon(r.category), size: 20, color: Palette.blue),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      s.category(r.category),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            _cell(
              140,
              Row(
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
            _cell(
              140,
              Row(
                children: [
                  const Icon(Icons.person_outline, size: 16),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      userText(r.ownerName),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            _cell(150, Text(s.dateTime(r.submittedAt))),
            _cell(120, StatusChip(r.status)),
            _cell(120, _dupChip(s, r)),
            _cell(
              150,
              Row(
                children: [
                  IconButton(
                    tooltip: s.t('crm.open'),
                    icon: const Icon(Icons.visibility_outlined),
                    onPressed: () => widget.nav.openReport(r.id),
                  ),
                  IconButton(
                    tooltip: s.t('crm.edit'),
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => widget.nav.openReport(r.id),
                  ),
                  PopupMenuButton<String>(
                    tooltip: s.t('crm.more'),
                    onSelected: (v) => widget.nav.openReport(
                      r.id,
                      tab: v == 'dup'
                          ? ReportTab.duplicates
                          : ReportTab.history,
                    ),
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: 'dup',
                        child: Text(s.t('crm.manageDuplicates')),
                      ),
                      PopupMenuItem(
                        value: 'history',
                        child: Text(s.t('detail.tabHistory')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dupChip(Strings s, Report r) {
    final isDup = r.isDuplicate;
    final n = r.duplicateCount;
    return Semantics(
      label: isDup
          ? s.t('crm.duplicateOfBadge', {'id': reportLabel(r.duplicateOf!)})
          : s.t('crm.reportsCount', {'n': n + 1}),
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: isDup
                ? const Color(0xFFEAE6FF)
                : (n > 0 ? const Color(0xFFFFEFD2) : Palette.tint),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isDup ? Icons.link : Icons.people_outline,
                size: 16,
                color: Palette.text,
              ),
              const SizedBox(width: 4),
              Text(
                isDup ? reportLabel(r.duplicateOf!) : '$n',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gridView(Strings s, List<Report> rows) => Padding(
    padding: const EdgeInsetsDirectional.all(8),
    child: Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final r in rows)
          SizedBox(
            width: 260,
            child: AppCard(
              onTap: () => widget.nav.openReport(r.id),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PhotoTile(photo: r.photos.first, size: 120),
                  const SizedBox(height: 8),
                  Text(
                    '${reportLabel(r.id)} · ${s.category(r.category)}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  Text(userText(r.streetOrArea)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      StatusChip(r.status),
                      const SizedBox(width: 8),
                      _dupChip(s, r),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );

  Widget _pager(
    Strings s,
    int total,
    int from,
    int shown,
    int page,
    int pages,
  ) {
    Widget numberButton(int i) => Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 3),
      child: i == page
          ? FilledButton(
              onPressed: null,
              style: FilledButton.styleFrom(
                minimumSize: const Size(40, 40),
                disabledBackgroundColor: Palette.blue,
                disabledForegroundColor: Colors.white,
              ),
              child: Text('${i + 1}'),
            )
          : OutlinedButton(
              onPressed: () => setState(() => _page = i),
              style: OutlinedButton.styleFrom(minimumSize: const Size(40, 40)),
              child: Text('${i + 1}'),
            ),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.all(12),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          Text(
            total == 0
                ? ''
                : s.t('crm.showing', {
                    'from': from + 1,
                    'to': from + shown,
                    'total': total,
                  }),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: s.t('crm.firstPage'),
                onPressed: page == 0 ? null : () => setState(() => _page = 0),
                icon: const Icon(Icons.keyboard_double_arrow_left),
              ),
              IconButton(
                tooltip: s.t('crm.prevPage'),
                onPressed: page == 0
                    ? null
                    : () => setState(() => _page = page - 1),
                icon: const Icon(Icons.chevron_left),
              ),
              for (var i = 0; i < pages && i < 7; i++) numberButton(i),
              IconButton(
                tooltip: s.t('crm.nextPage'),
                onPressed: page >= pages - 1
                    ? null
                    : () => setState(() => _page = page + 1),
                icon: const Icon(Icons.chevron_right),
              ),
              IconButton(
                tooltip: s.t('crm.lastPage'),
                onPressed: page >= pages - 1
                    ? null
                    : () => setState(() => _page = pages - 1),
                icon: const Icon(Icons.keyboard_double_arrow_right),
              ),
            ],
          ),
          DropdownButton<int>(
            value: _pageSize,
            underline: const SizedBox.shrink(),
            items: [
              for (final n in pageSizes)
                DropdownMenuItem(
                  value: n,
                  child: Text(s.t('crm.perPage', {'n': n})),
                ),
            ],
            onChanged: (v) => _reset(() => _pageSize = v ?? _pageSize),
          ),
        ],
      ),
    );
  }
}
